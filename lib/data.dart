/// title = عنوان دقیق صفحه در ویکی‌پدیای انگلیسی
class Item {
  final String title, name, note, lang;
  const Item(this.title, this.name, [this.note = '', this.lang = 'en']);
}

const eras = <String, List<Item>>{
  'تولد خودرو، ۱۸۸۶ تا ۱۹۱۹': [
    Item('Benz Patent-Motorwagen', 'بنز موتورواگن', '۱۸۸۶'),
    Item('Ford Model T', 'فورد مدل T', '۱۹۰۸'),
  ],
  'عصر شکوه، ۱۹۲۰ تا ۱۹۴۵': [
    Item('Bugatti Royale', 'بوگاتی رویال', '۱۹۲۷'),
    Item('Volkswagen Beetle', 'فولکس قورباغه‌ای', '۱۹۳۸'),
  ],
  'دوران طلایی، ۱۹۴۶ تا ۱۹۷۹': [
    Item('Mercedes-Benz 300 SL', 'مرسدس ۳۰۰SL', '۱۹۵۴'),
    Item('Jaguar E-Type', 'جگوار E-Type', '۱۹۶۱'),
    Item('Porsche 911', 'پورشه ۹۱۱', '۱۹۶۴'),
    Item('Ford Mustang', 'فورد موستانگ', '۱۹۶۴'),
    Item('Lamborghini Miura', 'لامبورگینی میورا', '۱۹۶۶'),
    Item('Paykan', 'پیکان', '۱۹۶۷'),
  ],
  'عصر ابرخودروها، ۱۹۸۰ تا ۲۰۰۹': [
    Item('Ferrari F40', 'فراری F40', '۱۹۸۷'),
    Item('McLaren F1', 'مک‌لارن F1', '۱۹۹۲'),
    Item('Bugatti Veyron', 'بوگاتی ویرون', '۲۰۰۵'),
  ],
  'امروز': [
    Item('Tesla Model S', 'تسلا مدل S', '۲۰۱۲'),
    Item('Rimac Nevera', 'ریماتس نوِرا', '۲۰۲۱'),
  ],
};

const drivers = <Item>[
  Item('Michael Schumacher', 'میشائیل شوماخر', '۷ قهرمانی'),
  Item('Lewis Hamilton', 'لوئیس همیلتون', '۷ قهرمانی'),
  Item('Juan Manuel Fangio', 'خوان مانوئل فانخیو', '۵ قهرمانی'),
  Item('Alain Prost', 'آلن پروست', '۴ قهرمانی'),
  Item('Sebastian Vettel', 'سباستین فتل', '۴ قهرمانی'),
  Item('Max Verstappen', 'ماکس فرستاپن', '۴ قهرمانی'),
  Item('Ayrton Senna', 'آیرتون سنا', '۳ قهرمانی'),
  Item('Niki Lauda', 'نیکی لائودا', '۳ قهرمانی'),
  Item('Jackie Stewart', 'جکی استوارت', '۳ قهرمانی'),
  Item('Jim Clark', 'جیم کلارک', '۲ قهرمانی'),
  Item('Graham Hill', 'گراهام هیل', '۲ قهرمانی'),
];
