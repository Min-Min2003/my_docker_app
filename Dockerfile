# ၁။ Python ပါပြီးသား ပေါ့ပါးတဲ့ Linux OS ကို ယူသုံးမယ်
FROM python:3.10-slim

# ၂။ Docker သေတ္တာထဲက Folder လမ်းကြောင်းကို သတ်မှတ်မယ်
WORKDIR /app

# ၃။ ကိုယ့်စက်ထဲက app.py ဖိုင်ကို Docker သေတ္တာထဲ ကူးထည့်မယ်
COPY app.py .

# ၄။ Docker သေတ္တာပွင့်လာရင် port 8000 ကနေ ပေးဝင်မယ်
EXPOSE 8000

# ၅။ ကွန်တိန်နာ စပွင့်တာနဲ့ ဒီ Code ကို Run ခိုင်းမယ်
CMD ["python", "app.py"]