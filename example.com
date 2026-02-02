# tạo file CNAME và push
echo "example.com" > CNAME
git add CNAME
git commit -m "Add CNAME for custom domain"
git push origin main
