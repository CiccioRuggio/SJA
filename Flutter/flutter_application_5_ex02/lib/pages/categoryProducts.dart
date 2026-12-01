import 'package:flutter/material.dart';
import 'package:flutter_application_5_ex02/pages/shared/appBar.dart';
import 'package:flutter_application_5_ex02/pages/shared/categoryRowList.dart';
import 'package:flutter_application_5_ex02/pages/model/productsModel.dart';
import 'package:flutter_application_5_ex02/pages/shared/productList.dart';

class MyCategoryProducts extends StatelessWidget {
  const MyCategoryProducts({super.key});

  static const route = "/categoryProduct";

  static final List<Productsmodel> productList = [
    Productsmodel(
      category: "Smartphone",
      productName: "iPhone 16",
      longCaption: "Uno smartphone potente e intuitivo, ideale per foto, video e uso quotidiano.",
      techSkill: "Display OLED, chip A18, fotocamera principale da 48 MP, 5G.",
      marca: "Apple",
      price: 979.00,
      avaibility: 0,
    ),
    Productsmodel(
      category: "Smartphone",
      productName: "Galaxy S25",
      longCaption: "Uno smartphone compatto di fascia alta con funzioni intelligenti e prestazioni rapide.",
      techSkill: "Display Dynamic AMOLED 2X a 120 Hz, Snapdragon 8 Elite, 5G, Galaxy AI.",
      marca: "Samsung",
      price: 929.00,
      avaibility: 8,
    ),
    Productsmodel(
      category: "Smartphone",
      productName: "Pixel 9",
      longCaption: "Uno smartphone pensato per la fotografia e l'esperienza Android con funzioni Google.",
      techSkill:
          "Display OLED, chip Tensor G4, fotocamera principale da 50 MP, 5G.",
      marca: "Google",
      price: 799.00,
      avaibility: 15,
    ),
    Productsmodel(
      category: "Smartphone",
      productName: "Xiaomi 15",
      longCaption: "Uno smartphone premium con schermo luminoso e comparto fotografico sviluppato con Leica.",
      techSkill:
          "Display AMOLED a 120 Hz, Snapdragon 8 Elite, fotocamere Leica, 5G.",
      marca: "Xiaomi",
      price: 899.00,
      avaibility: 3,
    ),
    Productsmodel(
      category: "Smartphone",
      productName: "OnePlus 13",
      longCaption: "Uno smartphone di fascia alta progettato per prestazioni fluide e autonomia prolungata.",
      techSkill: "Display AMOLED QHD+ a 120 Hz, Snapdragon 8 Elite, batteria da 6000 mAh, 5G.",
      marca: "OnePlus",
      price: 999.00,
      avaibility: 10,
    ),
    Productsmodel(
      category: "Computer",
      productName: "MacBook Air 13",
      longCaption: "Notebook leggero e silenzioso, adatto allo studio, al lavoro e alla creatività in mobilità.",
      techSkill:
          "Display Liquid Retina da 13 pollici, chip Apple M4, Wi-Fi 6E.",
      marca: "Apple",
      price: 1249.00,
      avaibility: 6,
    ),
    Productsmodel(
      category: "Computer",
      productName: "XPS 13",
      longCaption: "Notebook ultraportatile con design compatto, adatto alla produttività quotidiana.",
      techSkill: "Display da 13 pollici, processore Intel Core Ultra, SSD NVMe, Wi-Fi 7.",
      marca: "Dell",
      price: 1399.00,
      avaibility: 5,
    ),
    Productsmodel(
      category: "Computer",
      productName: "IdeaPad Slim 5",
      longCaption: "Notebook versatile per attività di lavoro, studio e intrattenimento.",
      techSkill:
          "Display da 14 pollici, processore AMD Ryzen 7, SSD NVMe, Wi-Fi 6E.",
      marca: "Lenovo",
      price: 799.00,
      avaibility: 14,
    ),
    Productsmodel(
      category: "Computer",
      productName: "Zenbook 14",
      longCaption: "Notebook sottile con schermo OLED, pensato per lavorare e creare anche in viaggio.",
      techSkill: "Display OLED da 14 pollici, processore Intel Core Ultra 7, SSD NVMe, Wi-Fi 6E.",
      marca: "ASUS",
      price: 1099.00,
      avaibility: 4,
    ),
    Productsmodel(
      category: "Computer",
      productName: "Pavilion 15",
      longCaption: "Notebook dal grande schermo per produttività, navigazione e multimedia.",
      techSkill: "Display Full HD da 15,6 pollici, processore Intel Core i5, SSD NVMe, Wi-Fi 6.",
      marca: "HP",
      price: 749.00,
      avaibility: 9,
    ),
    Productsmodel(
      category: "Tablet",
      productName: "iPad Air 11",
      longCaption: "Tablet sottile e versatile per prendere appunti, disegnare e guardare contenuti.",
      techSkill:
          "Display Liquid Retina da 11 pollici, chip Apple M3, Wi-Fi 6E.",
      marca: "Apple",
      price: 719.00,
      avaibility: 10,
    ),
    Productsmodel(
      category: "Tablet",
      productName: "Galaxy Tab S10",
      longCaption: "Tablet premium con ampio schermo, adatto alla produttività e all'intrattenimento.",
      techSkill: "Display Dynamic AMOLED 2X, S Pen inclusa, processore MediaTek Dimensity 9300+.",
      marca: "Samsung",
      price: 999.00,
      avaibility: 7,
    ),
    Productsmodel(
      category: "Tablet",
      productName: "Tab P12",
      longCaption: "Tablet con schermo ampio, utile per lo studio, la lettura e l'intrattenimento.",
      techSkill: "Display 3K da 12,7 pollici, processore MediaTek Dimensity 7050, supporto penna.",
      marca: "Lenovo",
      price: 399.00,
      avaibility: 12,
    ),
    Productsmodel(
      category: "Tablet",
      productName: "Pad 7",
      longCaption: "Tablet fluido e leggero per contenuti multimediali, navigazione e attività quotidiane.",
      techSkill:
          "Display 3.2K a 144 Hz, Snapdragon 7+ Gen 3, batteria da 8850 mAh.",
      marca: "Xiaomi",
      price: 449.00,
      avaibility: 5,
    ),
    Productsmodel(
      category: "Tablet",
      productName: "Surface Go 4",
      longCaption: "Tablet Windows compatto con supporto per tastiera, adatto al lavoro in mobilità.",
      techSkill: "Display PixelSense da 10,5 pollici, Intel N200, kickstand integrato.",
      marca: "Microsoft",
      price: 629.00,
      avaibility: 8,
    ),
    Productsmodel(
      category: "Accessori",
      productName: "AirPods Pro 2",
      longCaption: "Auricolari wireless con cancellazione del rumore e custodia di ricarica.",
      techSkill: "Cancellazione attiva del rumore, modalità Trasparenza, audio spaziale, USB-C.",
      marca: "Apple",
      price: 279.00,
      avaibility: 20,
    ),
    Productsmodel(
      category: "Accessori",
      productName: "WH-1000XM5",
      longCaption: "Cuffie over-ear progettate per ascolto immersivo e riduzione dei rumori esterni.",
      techSkill: "Cancellazione attiva del rumore, Bluetooth multipoint, autonomia fino a 30 ore.",
      marca: "Sony",
      price: 349.00,
      avaibility: 11,
    ),
    Productsmodel(
      category: "Accessori",
      productName: "737 Power Bank",
      longCaption: "Power bank ad alta capacità per ricaricare dispositivi anche durante i viaggi.",
      techSkill: "Capacità 24.000 mAh, USB-C Power Delivery fino a 140 W, display digitale.",
      marca: "Anker",
      price: 149.00,
      avaibility: 18,
    ),
    Productsmodel(
      category: "Accessori",
      productName: "Caricatore USB-C 20W",
      longCaption: "Alimentatore compatto per la ricarica rapida di smartphone e accessori compatibili.",
      techSkill:
          "Porta USB-C, potenza massima 20 W, supporto USB Power Delivery.",
      marca: "Apple",
      price: 25.00,
      avaibility: 25,
    ),
    Productsmodel(
      category: "Accessori",
      productName: "MX Master 3S",
      longCaption: "Mouse wireless ergonomico per produttività e controllo preciso su più dispositivi.",
      techSkill: "Sensore fino a 8000 DPI, rotella MagSpeed, connessione Bluetooth e USB Logi Bolt.",
      marca: "Logitech",
      price: 119.00,
      avaibility: 9,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments! as categoryArgs;

    final sortedList = productList
        .where((prodotto) => prodotto.category == args.category)
        .toList();

    return Scaffold(
      appBar: MyAppBar(
        title: args.category,
        showLeading: true,
        showActions: false,
        leadingRoute: "",
        categoryColor: args.categoryColor,
      ),
      backgroundColor: const Color(0xFFF7FAF9),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemBuilder: (context, index) {
          return MyProductList(product: sortedList[index]);
        },
        separatorBuilder: (context, index) {
          return const SizedBox(height: 2);
        },
        itemCount: sortedList.length,
      ),
    );
  }
}
