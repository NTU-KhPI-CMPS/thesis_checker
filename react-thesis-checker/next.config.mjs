/** @type {import('next').NextConfig} */
const nextConfig = {
  allowedDevOrigins: ['localhost','127.0.0.1','192.168.0.155'],
  turbopack: {
    root: process.cwd(),
  },
  typescript: {
    ignoreBuildErrors: true,
  },
  images: {
    unoptimized: true,
  },
}

export default nextConfig
