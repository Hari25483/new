# Quick Reference - Vercel Deployment

## 🚀 Quick Start

### Local Build Test
```bash
./build.sh
```

### Deploy to Vercel
```bash
./deploy.sh
```

## 📝 Manual Deployment

### Backend
```bash
cd backend
vercel --prod
```

### Frontend
```bash
cd frontend
vercel --prod
```

## 🔑 Required Environment Variables

### Backend (Set in Vercel Dashboard)
- `GEMINI_API_KEY` - Your Google Gemini API key
- `DATABASE_URL` - PostgreSQL connection string (recommended)

### Frontend (Set in Vercel Dashboard)
- `VITE_API_URL` - Your deployed backend URL (e.g., `https://your-backend.vercel.app/api`)

## 📦 Project Structure
```
/new
├── build.sh              # Build both backend and frontend
├── deploy.sh             # Interactive deployment helper
├── vercel.json           # Monorepo Vercel config (optional)
├── DEPLOYMENT.md         # Detailed deployment guide
│
├── backend/
│   ├── vercel.json       # Backend Vercel config
│   └── ...
│
└── frontend/
    ├── vercel.json       # Frontend Vercel config
    └── ...
```

## ⚠️ Important Notes

1. **Database**: SQLite doesn't work on Vercel. Use PostgreSQL (Vercel Postgres, Supabase, or Neon)

2. **File Storage**: Local file storage doesn't persist. Use:
   - Vercel Blob Storage
   - AWS S3
   - Cloudinary
   - Or store files in database as base64

3. **CORS**: Update backend CORS settings to allow your frontend domain

4. **API URL**: Make sure frontend `VITE_API_URL` points to deployed backend

## 📚 Full Documentation

See [DEPLOYMENT.md](./DEPLOYMENT.md) for complete deployment instructions.

## 🆘 Troubleshooting

- **Build fails**: Check Vercel logs in dashboard
- **API errors**: Verify CORS and environment variables
- **Database errors**: Confirm DATABASE_URL is set correctly
- **File upload fails**: Implement cloud storage solution

## 🔗 Useful Links

- [Vercel Dashboard](https://vercel.com/dashboard)
- [Vercel CLI Docs](https://vercel.com/docs/cli)
- [Prisma Deployment](https://www.prisma.io/docs/guides/deployment)
