FROM python:3.10

# Cài đặt dependencies của Odoo
RUN apt-get update && apt-get install -y \
    git gcc g++ nodejs npm libxml2-dev libxslt-dev \
    libldap2-dev libsasl2-dev libjpeg-dev libpq-dev \
    libffi-dev libssl-dev python3-dev postgresql-client \
    && npm install -g rtlcss \
    && apt-get clean

# Tạo user odoo
RUN useradd -m -d /odoo -U -r -s /bin/bash odoo

# Copy requirements và cài đặt
COPY requirements.txt /tmp/
RUN pip install --upgrade pip setuptools wheel Cython && \
    pip install --no-cache-dir -r /tmp/requirements.txt

# Set working directory
COPY . /odoo

# Set working directory
WORKDIR /odoo

# Mặc định chạy odoo
CMD ["python3", "odoo-bin"]