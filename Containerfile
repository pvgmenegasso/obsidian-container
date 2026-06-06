FROM alpine:3.19

ENV OBS_VERSION=1.9.16 \
    APPDIR=/opt/obsidian \
    USER=obsidian \
    HOME=/home/obsidian \
    DISPLAY=:1

RUN apk add --no-cache ca-certificates wget xvfb-run x11vnc ttf-dejavu alsa-lib libx11 libxkbcommon libxcursor libxrandr libxrender libxss \
 && adduser -D -h $HOME $USER \
 && mkdir -p $APPDIR $HOME/.config/obsidian \
 && chown -R $USER:$USER $APPDIR $HOME

WORKDIR $APPDIR

RUN wget -q -O Obsidian.AppImage "https://github.com/obsidianmd/obsidian-releases/releases/download/v${OBS_VERSION}/Obsidian-${OBS_VERSION}.AppImage" \
 && chmod +x Obsidian.AppImage \
 && chown $USER:$USER Obsidian.AppImage

COPY start.sh /usr/local/bin/start-obidian
RUN chmod +x /usr/local/bin/start-obidian && chown $USER:$USER /usr/local/bin/start-obidian

USER $USER
ENV PATH=$PATH:/usr/local/bin

CMD ["start-obidian"]
