import "package:flutter/material.dart";
import "package:flutter_application_4_ex01/pages/model/listModel.dart";
import "package:flutter_application_4_ex01/pages/shared/appBar.dart";
import "package:flutter_application_4_ex01/pages/shared/listItem.dart";

class MyDestinationPAge extends StatelessWidget {
  const MyDestinationPAge({super.key});

  static final List<Listmodel> tripList = [
    Listmodel(
      cityName: "Catania",
      nationName: "Italia",
      tripPrice: 545,
      caption: "Una bellissima vacanza a Catania, la città del sole",
      suggestedTime: "5 giorni",
      suggestedAttractions: [
        "Piazza del Duomo",
        "Lungomare",
        "Etna",
        "Castello Ursino",
      ],
      longInfoCaption: "Scopri Catania tra le facciate barocche del centro storico, i sapori della cucina siciliana e i paesaggi dell'Etna. Una città vivace affacciata sul mar Ionio, ideale per alternare cultura, passeggiate e gite nella natura.",
      photo: "assets/images/catania.webp",
    ),
    Listmodel(
      cityName: "Tokyo",
      nationName: "Giappone",
      tripPrice: 2300,
      caption: "Una settimana a visitare la città più grande del mondo nel paese del sol levante",
      suggestedTime: "7 giorni",
      suggestedAttractions: [
        "Shibuya e il suo attraversamento pedonale",
        "Tempio Sensō-ji ad Asakusa",
        "Santuario Meiji",
        "Giardini del Palazzo Imperiale",
      ],
      longInfoCaption: "Esplora i quartieri di Tokyo, dai templi storici di Asakusa alle luci di Shinjuku e Shibuya. La città offre cucina, musei e tradizioni da scoprire a ogni tappa: sette giorni permettono di visitare con calma le sue zone principali.",
      photo: "assets/images/tokyo.jpg",
    ),
    Listmodel(
      cityName: "Berlino",
      nationName: "Germania",
      tripPrice: 1100,
      caption: "Una settimana nella capitale tedesca, tra pub birra e cultura",
      suggestedTime: "5 giorni",
      suggestedAttractions: [
        "Porta di Brandeburgo",
        "Reichstag",
        "Isola dei Musei",
        "East Side Gallery",
      ],
      longInfoCaption: "Berlino unisce storia, arte contemporanea e una vivace scena culturale. Dedica del tempo ai luoghi legati alla storia della città e ai quartieri ricchi di locali, mercati e gallerie.",
      photo: "assets/images/berlino.jpeg",
    ),
    Listmodel(
      cityName: "Firenze",
      nationName: "Italia",
      tripPrice: 800,
      caption: "Quattro giorni nella bellissima culla della cultura Italiana",
      suggestedTime: "4 giorni",
      suggestedAttractions: [
        "Duomo di Santa Maria del Fiore",
        "Galleria degli Uffizi",
        "Ponte Vecchio",
        "Piazzale Michelangelo",
      ],
      longInfoCaption: "Firenze custodisce capolavori del Rinascimento, piazze storiche e botteghe artigiane. Quattro giorni sono ideali per visitare i musei principali, passeggiare lungo l'Arno e assaggiare la cucina toscana.",
      photo: "assets/images/Firenze.jpeg",
    ),
    Listmodel(
      cityName: "Parigi",
      nationName: "Francia",
      tripPrice: 1200,
      caption: "Quattro giorni per cercare la baguette perfetta",
      suggestedTime: "4 giorni",
      suggestedAttractions: [
        "Torre Eiffel",
        "Museo del Louvre",
        "Cattedrale di Notre-Dame",
        "Quartiere di Montmartre",
      ],
      longInfoCaption: "Parigi invita a passeggiare tra monumenti, musei e caffè. Organizza le visite per quartiere per goderti con calma i suoi luoghi più celebri e trovare una boulangerie da chiamare preferita.",
      photo: "assets/images/parigi.jpeg",
    ),
    Listmodel(
      cityName: "Londra",
      nationName: "Regno Unito",
      tripPrice: 1500,
      caption:
          "Cinque giorni cercando di entrare a Buckingm Palace senza permesso",
      suggestedTime: "5 giorni",
      suggestedAttractions: [
        "Buckingham Palace",
        "Torre di Londra",
        "British Museum",
        "Tower Bridge",
      ],
      longInfoCaption: "Londra offre musei, parchi e quartieri molto diversi tra loro. In cinque giorni puoi alternare le visite ai monumenti più noti con una passeggiata lungo il Tamigi e una sosta nei suoi mercati.",
      photo: "assets/images/londra.jpeg",
    ),
    Listmodel(
      cityName: "Barcellona",
      nationName: "Spagna",
      tripPrice: 600,
      caption: "Tre giorni in una città splendida, dai comprate",
      suggestedTime: "3 giorni",
      suggestedAttractions: [
        "Sagrada Família",
        "Parc Güell",
        "La Rambla",
        "Barri Gòtic",
      ],
      longInfoCaption: "Barcellona combina architettura modernista, spiagge urbane e vivaci piazze. Tre giorni permettono di scoprire le opere di Gaudí, passeggiare nel centro storico e assaggiare le specialità locali.",
      photo: "assets/images/barcellona.jpeg",
    ),
    Listmodel(
      cityName: "Atene",
      nationName: "Grecia",
      tripPrice: 1000,
      caption: "Mare? non so ho paura degli spartani",
      suggestedTime: "4 giorni",
      suggestedAttractions: [
        "Acropoli e Partenone",
        "Museo dell'Acropoli",
        "Quartiere di Plaka",
        "Antica Agorà",
      ],
      longInfoCaption: "Atene è un viaggio tra siti archeologici, musei e quartieri pieni di vita. Dedica una giornata all'Acropoli e lascia spazio per esplorare Plaka e assaggiare la cucina greca.",
      photo: "assets/images/atene.jpeg",
    ),
    Listmodel(
      cityName: "Sparta",
      nationName: "Grecia",
      tripPrice: 56000,
      caption: "Viaggio nel tempo eh",
      suggestedTime: "2 giorni",
      suggestedAttractions: [
        "Sito archeologico dell'antica Sparta",
        "Museo archeologico di Sparta",
        "Città bizantina di Mistrà",
        "Monte Taigeto",
      ],
      longInfoCaption: "Il viaggio nel tempo non è incluso, ma Sparta e la vicina Mistrà permettono di scoprire la storia dell'antica Grecia e del periodo bizantino. Due giorni sono sufficienti per visitare i siti principali e i dintorni.",
      photo: "assets/images/sparta.png",
    ),
    Listmodel(
      cityName: "Giove",
      nationName: "Sistema Solare",
      tripPrice: 1200000,
      caption: "Non so se toccheremo mai il suolo",
      suggestedTime: "Durata non disponibile: destinazione immaginaria",
      suggestedAttractions: [
        "Grande Macchia Rossa, osservata a distanza",
        "Fasce nuvolose di Giove",
        "Lune galileiane, osservate da un veicolo spaziale",
      ],
      longInfoCaption: "Un itinerario fantascientifico verso il gigante gassoso del Sistema Solare. Giove non ha una superficie solida su cui atterrare: le sue attrazioni si possono immaginare solo come osservazioni a distanza.",
      photo: "assets/images/giove.jpeg",
    ),
    Listmodel(
      cityName: "Non so",
      nationName: "non so",
      tripPrice: 202002,
      caption: "non sono pagato abbastanza",
      suggestedTime: "Da definire",
      suggestedAttractions: [
        "La destinazione a sorpresa",
        "Un itinerario ancora da scegliere",
        "Una pausa per decidere dove andare",
      ],
      longInfoCaption: "Una meta misteriosa per chi vuole improvvisare. Il programma, la durata e le attrazioni restano da definire: scegli la destinazione e trasforma l'incertezza in un'avventura.",
      photo: "assets/images/nonSo.jpeg",
    ),
  ];

  static const String destinationTitle = "Le Destinazioni Per Te";
  static const route = "/destination";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FAF9),
      appBar: MyAppBar(
        title: destinationTitle,
        showLeading: true,
        showActions: false,
        leadingRoute: "",
      ),
      body: ListView.separated(
        itemBuilder: (context, index) {
          return MyListItem(destination: tripList[index]);
        },
        separatorBuilder: (context, index) => const SizedBox(height: 2),
        itemCount: tripList.length,
      ),
    );
  }
}
