CC := gcc.exe

# 1. ローカルの各ディレクトリへのインクルードパスを明示（pkg-configに頼らない仕様）
CFLAGS := -Wall -Wextra -Werror -Isrc -Ilibusb -Itiny-AES-c -g -Og

# 2. ローカルの静的ライブラリを直接指定。
#    libusb-1.0.aが内部で依存するWindowsのネットワークライブラリ（lWs2_32）も結合
LDFLAGS := libusb/libusb-1.0.a -lWs2_32

# 3. オブジェクトファイルの定義
OBJS := src/main.o src/getopt.o src/stlink.o src/crypto.o tiny-AES-c/aes.o

# 4. 成果物名をWindowsに合わせて .exe に明示
TARGET := stlink-tool.exe

# デフォルトターゲット
all: $(TARGET)

%.o: %.c
	$(CC) $(CFLAGS) -o $@ -c $<

$(TARGET): $(OBJS)
	$(CC) $(OBJS) $(LDFLAGS) -o $@

clean:
	del /f src\*.o
	del /f tiny-AES-c\*.o
	del /f $(TARGET)