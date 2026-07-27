import type { NextConfig } from "next";

const nextConfig: NextConfig = {
    output: "standalone", // Без этого Docker-образ будет весить >1 ГБ
};

export default nextConfig;