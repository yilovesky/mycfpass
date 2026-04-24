FROM python:3.10-slim

ENV DEBIAN_FRONTEND=noninteractive
ENV PYTHONUNBUFFERED=1
ENV TZ=Asia/Shanghai
ENV WEB_ACCESS_CODE=admin123
ENV DATA_DIR=/data
ENV PORT=7860

RUN apt-get update -qq && apt-get install -y -qq     xvfb xauth python3-tk libglib2.0-0 libnss3 libnspr4     libatk1.0-0 libatk-bridge2.0-0 libcups2 libdrm2     libxkbcommon0 libxcomposite1 libxdamage1 libxfixes3     libxrandr2 libgbm1 libasound2 libpango-1.0-0     libcairo2 fonts-liberation fonts-noto-cjk wget     curl unzip libnss3-tools tzdata git     --no-install-recommends && rm -rf /var/lib/apt/lists/*

RUN wget -q -O /tmp/chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb     && apt-get update     && apt-get install -y -qq /tmp/chrome.deb     && rm -f /tmp/chrome.deb     && rm -rf /var/lib/apt/lists/*

WORKDIR /app
RUN mkdir -p /data /app/output/history_logs && chmod -R 777 /data /app/output || true
COPY . .
RUN pip install --no-cache-dir -r requirements.txt
RUN pip install --no-cache-dir pyvirtualdisplay seleniumbase loguru streamlit requests apscheduler imaplib2 streamlit-autorefresh
RUN sbase install chromedriver
RUN chmod +x /app/entrypoint.sh
EXPOSE 7860
ENTRYPOINT ["/app/entrypoint.sh"]
