# Deployment Guide for Vercel

This guide explains how to deploy the ATS Resume Tracker to Vercel.

## Prerequisites

1. Install Vercel CLI:
   ```bash
   npm install -g vercel
   ```

2. Login to Vercel:
   ```bash
   vercel login
   ```

## Deployment Options

### Option 1: Automated Build Script (Recommended for Local Testing)

Run the build script to prepare both backend and frontend:

```bash
chmod +x build.sh
./build.sh
```

This will:
- Install dependencies for both backend and frontend
- Generate Prisma client
- Build TypeScript files for backend
- Build React app with Vite for frontend

### Option 2: Deploy Backend and Frontend Separately

#### Deploy Backend

1. Navigate to backend directory:
   ```bash
   cd backend
   ```

2. Deploy to Vercel:
   ```bash
   vercel --prod
   ```

3. Set environment variables in Vercel dashboard or CLI:
   ```bash
   vercel env add GEMINI_API_KEY
   vercel env add DATABASE_URL
   ```

   For SQLite in production, you'll need to:
   - Use Vercel's file system (temporary) OR
   - Migrate to PostgreSQL (recommended for production)
   
   **PostgreSQL Setup (Recommended):**
   - Use Vercel Postgres or external provider (Supabase, Neon, etc.)
   - Update `DATABASE_URL` in environment variables
   - Run `npx prisma db push` with production DATABASE_URL

#### Deploy Frontend

1. Navigate to frontend directory:
   ```bash
   cd frontend
   ```

2. Set the backend API URL environment variable:
   ```bash
   vercel env add VITE_API_URL
   # Enter your backend URL, e.g., https://your-backend.vercel.app
   ```

3. Update the API service to use environment variable.
   Edit `frontend/src/services/api.ts`:
   ```typescript
   const API_URL = import.meta.env.VITE_API_URL || 'http://localhost:3001';
   ```

4. Deploy to Vercel:
   ```bash
   vercel --prod
   ```

### Option 3: Deploy from Git (Recommended for Production)

1. Push your code to GitHub/GitLab/Bitbucket

2. Import project in Vercel dashboard:
   - Go to https://vercel.com/dashboard
   - Click "Add New" → "Project"
   - Import your repository
   - Vercel will detect the monorepo structure

3. Configure build settings:
   
   **For Backend:**
   - Root Directory: `backend`
   - Build Command: `npm run build`
   - Output Directory: `dist`
   - Install Command: `npm install && npx prisma generate`
   
   **For Frontend:**
   - Root Directory: `frontend`
   - Framework Preset: Vite
   - Build Command: `npm run build`
   - Output Directory: `dist`

4. Set environment variables in Vercel dashboard for each project

## Environment Variables

### Backend Environment Variables

Set these in Vercel dashboard under Settings → Environment Variables:

| Variable | Description | Example |
|----------|-------------|---------|
| `GEMINI_API_KEY` | Google Gemini API key | `AIzaSy...` |
| `DATABASE_URL` | Database connection string | `postgresql://user:pass@host/db` |
| `PORT` | Server port (optional) | `3001` |
| `NODE_ENV` | Environment | `production` |

### Frontend Environment Variables

| Variable | Description | Example |
|----------|-------------|---------|
| `VITE_API_URL` | Backend API URL | `https://your-backend.vercel.app` |

## Post-Deployment Steps

1. **Update API URL in Frontend:**
   - Ensure `VITE_API_URL` points to your deployed backend
   - Rebuild and redeploy frontend if needed

2. **Configure CORS:**
   - Update backend to allow your frontend domain
   - Check `backend/src/index.ts` CORS configuration

3. **Database Setup:**
   - If using PostgreSQL, run migrations:
     ```bash
     npx prisma db push
     ```
   - Or use Prisma Migrate for production:
     ```bash
     npx prisma migrate deploy
     ```

4. **Test the Deployment:**
   - Visit your frontend URL
   - Upload a test resume
   - Verify API connectivity

## File Storage Considerations

The current setup uses local file storage for resumes (`backend/uploads/`). For production:

### Option 1: Vercel Blob Storage
```bash
npm install @vercel/blob
```

### Option 2: AWS S3 or Cloudinary
- Integrate cloud storage service
- Update file upload logic in `backend/src/controllers/applicant.controller.ts`

### Option 3: Store in Database
- Convert files to base64 and store in database
- Adjust Prisma schema and upload logic

## Troubleshooting

### Build Fails
- Check build logs in Vercel dashboard
- Ensure all dependencies are in `dependencies`, not `devDependencies`
- Verify Node.js version compatibility

### API Connection Issues
- Verify `VITE_API_URL` is set correctly
- Check CORS configuration in backend
- Ensure backend is deployed and accessible

### Database Issues
- SQLite doesn't persist on Vercel (use PostgreSQL)
- Verify `DATABASE_URL` is set correctly
- Run `npx prisma generate` after any schema changes

### File Upload Issues
- Implement cloud storage for production
- Vercel has read-only file system except `/tmp`

## Monitoring

- Check Vercel dashboard for logs
- Set up monitoring alerts
- Use Vercel Analytics for frontend performance

## Continuous Deployment

Once connected to Git:
- Push to `main` branch → automatic production deployment
- Push to other branches → preview deployments
- Configure branch protection rules as needed

## Cost Optimization

- Use Vercel's free tier for development
- Optimize bundle size with tree-shaking
- Implement caching strategies
- Consider serverless function limits

## Security Checklist

- [ ] Environment variables set correctly
- [ ] CORS configured properly
- [ ] API rate limiting implemented
- [ ] File upload size limits set
- [ ] Database connection secured
- [ ] API keys not exposed in frontend
- [ ] HTTPS enabled (automatic on Vercel)

## Additional Resources

- [Vercel Documentation](https://vercel.com/docs)
- [Prisma Deployment Guide](https://www.prisma.io/docs/guides/deployment)
- [Vite Production Build](https://vitejs.dev/guide/build.html)
