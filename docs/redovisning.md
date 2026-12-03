# Presentation

## Bakgrund/Syfte/Målgrupp

Målgruppen är alla organisationer där man ska samsas om olika möteslokaler. Syftet är att hjälpa dessa hålla reda på sina lokaler och vad som är bokat när.

### Varför ville ni bygga just detta projekt?

Vi hade ett par saker vi funderade på till att börja med men valde detta då vi tänkte att det var lagom stort både för att alla skulle ha saker att göra i det, och för att få en variation på utmaningar.

### Vad hoppades ni lära er?

Framför allt mer att arbeta formaliserat i grupp, men även att sätta React-kursen i praktik.

### Vilket värde skapar projektet?

Det hjälper organisationer (t ex företag) ordna bokningar till sina lokaler så det inte blir interna konflikter kring dessa.

## Demo

Förbered olika användarflöden tex En admin loggar in och rensar bland användare eller En användare loggar in och skapar ett ärende.

- Börja med vanlig användare blabla@hotmail.com i org Konsultgruppen
  - Visa Hus, gå in på ett hus, visa rum, visa hur man bokar, gå till mina bokningar, visa hur man kan söka lediga tider och boka där.
- Gå in som orgadmin bert@larsson.com
  - Visa att det kommer upp nya saker på Medlemmar, Lägg till hus, redigera/lägg till rum.
- Gå in som orgägare erik.svensson@example.com
  - visa att man även kan lämna över org.
- Gå in som sysadmin anna.andersson@example.com
  - visa systemadmin-menyn att man kan lägga till organisation.

### Beslut, valideringar, felhantering

- Visa Tech Solutions/Lilla Mötesrummet som har en bokning 9/12, vad som händer om man försöker boka en tid samtidigt som den.
- Genomgående tema på alla sidor, formulär ser likadana ut, t ex att justera deltagare på en bokning ser likadant ut på olika sidor.

## Beslut/Händelser (Man kan lätt skippa denna)

### Hände något särskilt under projektets gång?

Har flutit på rätt bra, det har mest varit småsaker som behövt justeras/diskuteras.

### Välj ut några avgörande beslut ni tog.

Under resans gång kom frågan om tidszoner upp. Där valde vi att låta systemet hantera dessa då det är bättre att göra det rätt från början än att försöka få in dem i ett senare skede.

Från början hade vi även tankar på någon form av meddelandefunktion, men vi valde att låta användarna hantera sådant utanför systemet för att vi inte skulle behöva bekymra oss om GDPR, abuse, och liknande.

## Samarbete

### Hur delade ni upp arbetet?

Vi började med att skapa en massa user stories och lägga in dem som issues, och sedan tog alla och betade av dem en efter en. Så småningom blev vi klara med grundplåten och började jobba på förbättringar. Mot slutet så blev det mer att man lade in en issue själv och hanterade den direkt när det bara gällde småsaker.

### Vad var lätt/svårt?

Ibland blev det lite kollisioner när man löste saker på olika sätt, och sedan försökte bygga vidare på någon som gjort saker på ett sätt man själv inte hade tänkt. Det kunde vara svårt att sätta sig in i kollegans kod.

Vissa issues kunde ibland ge merge-konflikter. Detta var framför allt i början när vi jobbade på större issues som hade mer risk att kollidera med varandra. Ett sätt vi löste det på var att man mergade in main i sin egen branch och kollade att allt funkade innan man skickade upp det som en PR.

Vi har även försökt se till att senare tillägg är anpassade till hur andra redan har gjort sina saker. T ex hantering av deltagare på en bokning.

### Vad gillade/ogillade ni?

Man fick rätt bra struktur på arbetet till skillnad från hur vi ofta har jobbat i tidigare projekt. Det har också varit mer avgränsade småbitar att jobba på i stället för att någon hanterar en hel drös relaterade saker på egen hand. Det gjorde det också lätt att hoppa på nya issues när man var klar med det man redan gjort.

Ibland kunde det vara lite väntetid på "nästa steg" när man slängt upp en PR, men det var rätt lite.

Skillnaden mellan review, retro, och veckoplanering var lite luddig. Kanske hade varit tydligare om vi jobbat med folk som är erfarna inom metoden men nu var vi alla nybörjare.

### SCRUM tips och tricks?

Inga direkta saker mer än att följa mallarna.
