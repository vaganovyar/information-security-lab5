FROM python:3

RUN useradd -m appuser

WORKDIR /usr/share/sstype
ADD ./ /usr/share/sstype

RUN pip install --no-cache-dir -r requirements.txt

RUN chown -R appuser:appuser /usr/share/sstype

USER appuser

CMD python src/server.py