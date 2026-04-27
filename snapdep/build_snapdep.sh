set -x

go version
pwd
ls -lh
cd onrender
mydir=$PWD

# go mod tidy
# go mod download

# wget https://github.com/jedisct1/libsodium/releases/download/1.0.22-RELEASE/libsodium-1.0.22.tar.gz
# tar xf libsodium-1.0.22.tar.gz
# cd libsodium-1.0.22
# ./configure --prefix=$mydir/devsys/
# make && make install
# cd $mydir

# wget https://github.com/xiph/opus/releases/download/v1.5.2/opus-1.5.2.tar.gz
# tar xf opus-1.5.2.tar.gz
# cd opus-1.5.2
# ./configure --prefix=$mydir/devsys/
# make && make install
# cd $mydir

# wget https://github.com/webmproject/libvpx/archive/refs/tags/v1.16.0.tar.gz
# tar xf v1.16.0.tar.gz
# cd libvpx-1.16.0
# ./configure --prefix=$mydir/devsys/
# make && make install
# cd $mydir

# git clone --depth 1 https://github.com/TokTok/c-toxcore
# cd c-toxcore
# ./autogen.sh
# export PKG_CONFIG_PATH=$mydir/devsys/lib/pkgconfig
# ./configure --prefix=$mydir/devsys/
# make && make install
# cd $mydir

###

git clone --depth 1 https://github.com/envsh/vcpkgbin.git
git clone --depth 1 -b deplib-static https://github.com/envsh/go-toxcore-c.git
rm -rfv go-toxcore-c/lib
rm -rfv go-toxcore-c/include
cp -va vcpkgbin/arm64-linux227/* go-toxcore-c/
# cp -va devsys/* go-toxcore-c/
# cp -va devsys/* /go/pkg/mod/github.com/envsh/go-toxcore-c@v0.2.1-0.20260417070150-2e770dc8bf6d/

echo "replace github.com/TokTok/go-toxcore-c => ./go-toxcore-c" >> go.mod
# export CGO_CFLAGS="-I$mydir/vcpkgbin/arm-linux227/include"
# export CGO_LDFLAGS="-L$mydir/vcpkgbin/arm-linux227/lib"
# export PKG_CONFIG_PATH=$mydir/vcpkgbin/arm64-linux227/lib/pkgconfig

go mod tidy
# go build -o ../main123
# chmod +x ../main123

# go build -o ./main123
# chmod +x ./main123
