// =====================================================
// S.I.D.: THE STOLEN VIOLIN (working title)
// Choice book for Thomas. Draft 2.
//
// Tags the web player reads:
//   # image: name      picture for this scene
//   # note: text       adds a line to the notebook tab
//   # question: n      marks a case-board question
//   # input: varname   show a text box, store the answer in varname
// =====================================================

VAR q1_done = false
VAR q2_done = false
VAR q3_done = false
VAR q4_done = false
VAR locker_guess = 0

-> start

// -----------------------------------------------------
// OPENING: THE CHIEF'S OFFICE
// -----------------------------------------------------
=== start ===
# image: chief_office
It is eight o'clock in the morning. The S.I.D. building is still quiet. The cleaners are only just finishing the stairs.
Your door opens without a knock. It's the Chief.
"Bones. Good. You're already here."
He puts a newspaper on your desk. On the front page is a photo of a man with a violin.
"This is Elias Richter, the best violinist in Neuheim. Yesterday someone stole his violin. It was made two hundred years ago in the Marchetti workshop, and it's worth 45,000 Kronen."
The Chief taps the photo with one thick finger.
"Normally, I wouldn't get involved in a case like this. But I have season tickets for the box at the Emperor's right hand, and I have no intention of letting this season start with anything but the most fantastic of openings. Go to the opera house. Find out what happened. And find that damn violin."
He walks out. You hear his heavy footsteps go down the hall.
# note: Elias Richter's violin was stolen yesterday. It was made in the Marchetti workshop and is worth 45,000 Kronen.
# note: The concert season opens in four days.
- (choose)
* [Make a coffee]
    # image: office
    You wait until the footsteps are gone. Then you make yourself a strong black coffee and carry it to the window.
    Below you, Neuheim is waking up. The trams ring their bells as they swing around the corners. Waiters roll up the striped awnings of the cafés and set out little round tables. The morning sun catches the copper domes, the green roofs and the golden towers of the old city, and far away, over the harbour, a silver airship drifts slowly towards the sea.
    -> choose
+ [Go to the opera house]
    -> travel_opera

=== travel_opera ===
# image: tram_to_opera
You put on your hat and coat and walk down to the street. You jump onto a red-and-cream tram and ride across the river, past flower sellers, newspaper stands and the tall glass windows of the department stores.
The Neuheim State Opera stands at the end of a wide square with a fountain in the middle. It is a palace of white stone, with golden statues along the roof and a great glass dome that shines like a soap bubble in the sun. Over the main doors, two bronze women hold up a giant clock.
Even after the theft, the opera house is full of life. Vans are unloading costumes in long paper bags. Workmen are carrying painted scenery through the side gates: a castle wall, a forest, a ship's mast. Somewhere inside, a trumpet is practising the same four notes again and again.
-> opera_hub

// -----------------------------------------------------
// OPERA HOUSE HUB
// -----------------------------------------------------
=== opera_hub ===
# image: opera_outside
{opera_hub > 1: You stop for a moment in the middle of the busy opera house and look at your notebook.}
What do you do next?
* [Look at the front of the opera house] -> front_of_house
* [Look at the stage] -> stage
* [Walk through the backstage corridors] -> backstage
* [Look at the dressing rooms] -> dressing_rooms
* [Walk around the outside of the building] -> side_door
+ [Go back to the office and think]
    { opera_done():
        -> office_return
    - else:
        You don't have enough to think about yet. There is still more to see here.
        -> opera_hub
    }

=== function opera_done() ===
~ return front_of_house && stage && backstage && dressing_rooms && side_door

=== front_of_house ===
# image: opera_foyer
You walk into the great hall at the front of the opera house. Red carpets run up a wide marble staircase that splits in two, left and right. Above you hangs a giant glass chandelier shaped like an upside-down wedding cake. The walls are painted with gold leaves and flowers, and tall mirrors make the hall look twice as big.
- (opts)
* [Look around]
    # image: opera_foyer
    Even in the morning, the hall is busy. Ushers in red jackets are polishing the brass rails. Waiters are setting up the café with silver coffee pots and towers of little cakes. At the ticket windows, a line of people is already waiting for tickets to the first night.
    On a show night, there are hundreds of people here in their best clothes, plus guards, ushers and waiters everywhere you look. Nobody could carry a violin through this hall without being seen.
    # image: interview_guard
    An old guard with white gloves tells you: "And when there's no show, we keep this hall dark and locked. We walk through it all night with our lamps. If we hear anyone in here, we know they shouldn't be here."
    # note: Front hall: always full of people, or dark and locked with guards walking through it. Nobody could take the violin out this way.
    -> opts
* [Talk to the director]
    # image: interview_fassbinder
    Frau Helena Fassbinder, the director of the opera, meets you at the top of the stairs. She is a tall woman in a green dress, and she looks like she hasn't slept.
    "Yesterday was a normal rehearsal day," she says. "The usual fans were there. They come almost every day to listen to the orchestra practise. And the men from Funke Electrical were in and out all day, fixing the stage lights before the new season."
    "Did you know all the electricians?" you ask.
    She thinks about it. "Well, no. Not by name. But they all had the same yellow hard hats, heavy boots and toolboxes. So we knew they were electricians."
    # note: Director: the usual fans came to the rehearsal.
    # note: Director: electricians from Funke Electrical came in and out all day. They all wore yellow hard hats and carried toolboxes.
    -> opts
* ->
    -> opera_hub

=== stage ===
# image: opera_stage
You walk into the theatre. Hundreds of red velvet seats rise up in curves towards a ceiling painted with stars and planets. Five floors of private boxes, each one trimmed with gold, look down on the stage. In the middle of the first floor is the biggest box of all, with a golden crown over it: the Emperor's box.
On the stage, the orchestra is rehearsing.
- (opts)
* [Watch the rehearsal]
    # image: opera_stage
    You sit down in the back row and listen. The music fills the whole theatre, soft at first and then huge, like a storm coming in from the sea.
    At the front of the orchestra, Elias Richter plays a borrowed violin. He plays well. But after every few bars he frowns and looks down at the violin, as if it had said something rude. It doesn't sound quite like his own.
    -> opts
* [Talk to Elias Richter]
    # image: interview_richter
    In the break, Richter walks down from the stage to talk to you. He is younger than you expected, with wild dark hair and ink stains on his fingers from writing music.
    "Yesterday at eleven o'clock, I put my violin on its stand in the tuning room," he says. "Then I went to get a coffee. When I came back at twenty past eleven, it was gone. The case was still there. Only the violin was missing."
    "Do you have any enemies in the orchestra?" you ask.
    "Enemies?" Richter laughs and shakes his head. "No. We are like a family here."
    "What about the second violinist?"
    # image: interview_voss
    A young man with round glasses has been listening from the stage. He climbs down and holds out his hand. "Theodor Voss. Second violin. And you can stop looking at me like that, detective."
    "Why would I stop?"
    "Because I don't need Elias's violin. Everybody knows I'm going up. In a year or two, another city will ask me to be their first violin. And one day, when Elias retires, I'll come back and take his chair. Fairly. Why would I throw all that away for one violin?"
    # note: Richter: he left his violin in the tuning room at 11:00. At 11:20 it was gone.
    # note: Theodor Voss, second violin: he is a rising star and will get his own first-violin job fairly. He doesn't need to steal.
    -> opts
* ->
    -> opera_hub

=== backstage ===
# image: backstage_corridors
Behind the stage is another world. Narrow corridors twist left and right. Iron stairs go up into the dark, where ropes and painted backdrops hang from the ceiling. Every few steps there is another door.
- (opts)
* [Walk through the corridors]
    # image: backstage_corridors
    You try to find your way. Every second door is locked. You go up one staircase and come down another, and after ten minutes you are standing in front of the same fire bucket you passed at the start.
    A young stagehand with sawdust in his hair finds you. "Everybody gets lost here the first time, sir. Only the musicians and the crew know the way."
    He walks you back. On the way, he tells you that the musicians always carry their instruments onto the stage themselves, and carry them off again when they finish. "Nobody leaves an instrument back here. It's too easy to knock over in the dark."
    # note: Backstage: a maze of locked doors. Only musicians and crew know the way. Instruments are never left here.
    -> opts
* [Talk to the head of security]
    # image: interview_wendt
    Herr Karl Wendt is the head of security. He is a broad man with a grey moustache, and he keeps a small book of names in his top pocket.
    "Nobody gets back here who shouldn't be here," he says. "We know the fans. It's the same faces every day. They sit in the theatre and listen to the musicians warm up and practise. Sometimes they talk about music with them in the café, and once or twice they've even played together. It's very friendly. Music teachers from all over Neuheim bring their students to watch. But if any of them walk through a backstage door, we stop them and send them back to their seats."
    "And the electricians?"
    "We checked their papers in the morning, when they arrived. After that, they went in and out all day with their ladders and toolboxes."
    # note: Head of security: the guards know the fans' faces and stop them at the backstage doors.
    # note: Head of security: the electricians' papers were checked only in the morning.
    -> opts
* ->
    -> opera_hub

=== dressing_rooms ===
# image: dressing_rooms
The dressing rooms and the tuning room are at the back of the opera house, down a long corridor with a worn green carpet. Each door has a little brass sign with a name on it.
- (opts)
* [Look around]
    # image: dressing_rooms
    Most of the doors are open. Inside, violins, cellos and flutes lie everywhere: on chairs, on tables, on music stands, on top of coats. Most of them are out of their cases. Nobody seems to worry about it. None of the doors have locks.
    At the end of the corridor, only a few steps away, there is a small side door that leads outside. A warm breeze is coming in through it.
    # note: Dressing rooms: instruments are left out and the doors have no locks. They are a few steps from a side door.
    -> opts
* [Look at the tuning room]
    # image: dressing_rooms
    The tuning room is small, with a piano in the corner and a big window full of sunlight. In the middle stands Richter's violin stand, empty. His open violin case lies on a chair next to it, with its blue velvet lining and the shape of the violin pressed into it.
    On the floor next to the stand, you see a short piece of red electrical wire.
    "Odd," you think. The electricians were fixing the lights on the stage, not back here. You pick up the wire and slip it into your pocket.
    # note: Tuning room: a short piece of red electrical wire on the floor next to Richter's empty stand. The electricians were working on the stage, not here.
    -> opts
* ->
    -> opera_hub

=== side_door ===
# image: side_door
You go out through the front doors and walk around the opera house. Along the side of the building, there is a narrow lane with ivy on the walls and a row of dustbins.
- (opts)
* [Walk to the back of the building]
    # image: side_door
    At the back, you find the small side door that leads to the dressing rooms. It is propped open with a wooden chair.
    Two musicians are sitting outside in the sun on upturned crates. One is smoking a fat cigar. The other is eating a croissant and getting crumbs all over her black skirt. Next to them is a little table with two coffee cups, an ashtray and a pack of cards. It looks like they have been coming here for years.
    "Is this door always open?" you ask.
    "Most of the day," says the man with the cigar. "This is our break room. We come out for a smoke, or a bit of sun. Sometimes we forget to close the door when we go back in."
    # note: Side door: it is open most of the day because the musicians take their breaks there.
    -> opts
* [Talk to the musicians]
    # image: side_door
    The musicians are Greta, who plays the cello, and Otto, who plays the horn.
    "The police think one of us took Elias's violin?" Greta shakes her head. "Everybody loves Elias. And any musician who steals from another musician is finished. No orchestra in the world would ever take them again."
    "And it wouldn't even work," says Otto. "Elias can play on any violin. Yes, his own is special. But he has four whole days. By opening night he'll be used to the new one, and only the critics will hear the difference."
    # note: Musicians: everybody likes Richter. A musician who steals would never work again.
    # note: Musicians: Richter can play any violin, and he has four days to get used to a new one.
    -> opts
* ->
    -> opera_hub

// -----------------------------------------------------
// RETURN TO THE OFFICE: QUESTIONS 1 AND 2
// -----------------------------------------------------
=== office_return ===
# image: office_evening
You take the tram back across the river. The sun is going down, and the street lamps are coming on one by one, round white globes on curly iron posts.
In your office, you hang up your hat, make a fresh coffee and spread your notes across the desk. You put the piece of red wire next to them.
It's time to answer the first questions on the case board.
-> q1 -> q2 -> office

=== q1 ===
# question: 1
Question 1: How did the thief get to the violin?
* [Through the front hall, during a show]
    You read your notes again. The front hall is always full of people on a show night. When there's no show, it's dark and locked, and the guards walk through it with their lamps. Nobody could carry a violin out that way.
    -> q1
* [Through the stage and the backstage corridors]
    You read your notes again. Backstage is a maze of locked doors, and only the musicians and the crew know the way. And the musicians never leave their instruments there. There was no violin to steal.
    -> q1
* [Through the side door, into the dressing rooms]
    Yes. The side door is open most of the day while the musicians take their breaks. A few steps inside are the dressing rooms and the tuning room, with instruments lying everywhere and no locks on the doors.
    ~ q1_done = true
    ->->

=== q2 ===
# question: 2
Question 2: What kind of person took the violin?
* [Another musician]
    You read your notes again. Everybody likes Richter. A musician who steals would never play in an orchestra again. And Richter can play any violin, so stealing his wouldn't even stop him. Even Voss, the second violin, will get his chance fairly. It wasn't a musician.
    -> q2
* [A crazy fan]
    You read your notes again. The guards know every fan's face, and they stop them at the backstage doors. A fan couldn't get to the tuning room. It wasn't a fan.
    -> q2
* [A thief dressed as an electrician]
    Yes. The electricians' papers were only checked in the morning. After that, anyone in a yellow hard hat with a toolbox could walk in and out all day, and nobody would look twice. And somebody dropped a piece of electrical wire in a room where no electrician was working.
    ~ q2_done = true
    ->->

// -----------------------------------------------------
// OFFICE HUB: THE CITY
// -----------------------------------------------------
=== office ===
{ all_shops() && not q3_done:
    -> q3_prompt
}
# image: office
{ office == 1:
    You lean back in your chair. A thief stole the violin. But a thief doesn't want a violin. A thief wants money. So he has to sell it. But who would buy it? And where?
    You need to talk to people who know about buying and selling. Someone who knows the streets, and someone who knows violins.
}
{ folso && conservatory && not all_shops():
    Now you know how buying and selling a famous violin works. Time to visit the shops.
}
Where do you go?
* [Visit Folso, the Beggar King] -> folso
* [Visit the Imperial Conservatory of Music] -> conservatory
* {folso && conservatory} [Hofmann & Sons, violin makers] -> hofmann
* {folso && conservatory} [Musikhaus Rosen, music shop] -> rosen
* {folso && conservatory} [Weidenfeld Auction House] -> weidenfeld
* {folso && conservatory} [Kranz Antiques] -> kranz
* {folso && conservatory} [Gruber Pawn and Loan] -> gruber
* {folso && conservatory} [The Golden Anchor Pawnbrokers] -> golden_anchor
* {q3_done} [Go to the warehouses at the Commercial Harbour] -> warehouse

=== function all_shops() ===
~ return hofmann && rosen && weidenfeld && kranz && gruber && golden_anchor

=== folso ===
# image: folso_station
You take the tram to the new Imperial Central Station. You walk past the fountains and the blooming cherry trees at the entrance, and into the great marble hall, where the departure board clicks and rattles and a thousand voices echo under the glass roof.
Then you turn left, and left again, and down a staircase that most people never notice, into the older parts of the station. Here the tiles are cracked and the lamps are dim. At the end of a dusty corridor, behind a stack of old luggage carts, there is an iron ladder going down into the dark.
Long ago, the Emperor's grandfather started building a private underground railway, just for the Imperial family. But it was never finished. He decided a private tram was more comfortable, and the tunnels were closed and forgotten.
Not forgotten by everyone. At the bottom of the ladder, a thin man in a patched coat steps out of the shadows. He recognises you, nods, and knocks on a metal door: three slow knocks, two fast. The door swings open.
Behind it is the Beggar King's secret kingdom. The old platform is full of tents and little huts made of crates and curtains. Strings of lamps hang along the tunnel. Somewhere a pot of soup is bubbling, children are playing football with a ball made of rags, and an old woman is mending a coat by lamplight.
Folso sits at the end of the platform on a throne made from old train seats. He is a big man with a grey beard and sharp, clever eyes.
"Bones! I read about the violin. Even I know who Elias Richter is."
- (opts)
* [Ask: Who would buy the violin?]
    "Nobody, not now," says Folso. "The whole city is looking for that violin. It's too hot. If a fence bought it, he wouldn't put it on a shelf. He'd hide it and wait until people forget. Somewhere big and quiet, where nobody asks questions. A warehouse down at the harbour, maybe."
    # note: Folso: the violin is too famous to sell now. A fence will hide it, maybe in a warehouse at the harbour.
    -> opts
* [Ask: Could a small shop buy it?]
    Folso shakes his head. "A small shop? With what money? That violin is worth 45,000 Kronen. A small shop can't pay even a tiny part of that."
    # note: Folso: a small shop can't pay enough for the violin.
    -> opts
* [Ask: What kind of thief takes a violin?]
    "Not a hungry one," says Folso. "If you just need quick cash, you steal a wallet or a bicycle. Something easy to sell tomorrow. A famous violin is a big job. That thief planned it, and he already knew who would buy it."
    # note: Folso: a thief who wants quick cash steals something easy. This thief planned the job.
    -> opts
* -> leave
= leave
"Good luck, Bones," says Folso, with a lazy salute. One of his people leads you back through the tunnels, up the iron ladder and out into the bright marble hall of the station.
+ [Back to the office] -> office

=== conservatory ===
# image: conservatory
The Imperial Conservatory of Music stands in the University District, at the top of a long flight of steps. It is a cream-coloured building with tall arched windows, and over the door, two stone angels play stone trumpets. In the garden, a fountain splashes between rose beds. From every open window comes a different sound: a piano, a flute, a singer going up and down the same scale.
Professor Adalbert Sommer teaches violin here. He is a small, neat old man with a white beard and a bow tie. He taught Elias Richter when Richter was only fourteen.
- (opts)
* [Ask: Would a music shop buy the violin?]
    # image: interview_sommer
    "Never," says the professor. "Every good shop and auction house in Neuheim knows Richter's violin. They would know it the second they saw it. If they bought it, the whole city would find out, and their business would be finished for ever."
    # note: Professor: a good shop or auction house would know the violin at once. Buying it would finish their business.
    -> opts
* [Ask: Are you worried about the violin?]
    # image: interview_sommer
    "Yes, very worried," says the professor. "Not only because it's stolen. I'm worried that the thief won't take care of it."
    "What do you mean?"
    "A violin is made of thin wood and glue. It hates damp air, and it hates salt even more. Here in Neuheim, the sea is right next to the city. If someone keeps that violin in a wet cellar or a boat, the wood will swell and crack, and two hundred years of music will be gone. Anyone who knows violins keeps them dry and sealed."
    # note: Professor: violins hate damp air and salt. They must be kept dry and sealed.
    -> opts
* -> leave
= leave
Professor Sommer walks you down the steps to the street. "Please find it, detective," he says quietly.
+ [Back to the office] -> office

// -----------------------------------------------------
// THE SIX SHOPS
// -----------------------------------------------------
=== hofmann ===
# image: hofmann
Hofmann & Sons has made violins in Neuheim for a hundred and fifty years. The shop is in the Old Money Estates, on a quiet street of tall white houses. Inside, the walls are dark wood, and the violins hang in glass cases like jewels in a museum. It smells of varnish and pine.
Old Herr Hofmann looks at you over his gold glasses.
"Richter's violin? I've held it in my own hands. I fixed its neck when he was twenty. If anybody brought it in here, I would know it at once, and I would call the police before he reached the door."
# note: Hofmann & Sons: old Herr Hofmann knows the violin and would call the police.
+ [Back to the office] -> office

=== rosen ===
# image: rosen
Musikhaus Rosen is on a busy street near the university. It's a bright, noisy shop full of students buying strings, sheet music, metronomes and cheap violins. A record player in the corner is playing a waltz.
Frau Rosen, the owner, shows you a thick book with a red cover.
"Every instrument we buy, we write down who sold it, with their name and address. The police come and check this book every month. A stolen Marchetti violin? In my shop? Never."
# note: Musikhaus Rosen: they write down every seller, and the police check their book every month.
+ [Back to the office] -> office

=== weidenfeld ===
# image: weidenfeld
Weidenfeld Auction House is a grand building in the Financial Core, with marble columns and a doorman in a top hat. Rich people come here to buy paintings, jewels, clocks and rare instruments.
Herr Weidenfeld gives you a thick catalogue full of photographs.
"Everything we sell is in this catalogue, with photos, for the whole city to see. The newspapers write about our sales. If we tried to sell Richter's violin, it would be on the front page the next morning."
# note: Weidenfeld Auction House: everything they sell is shown in a public catalogue with photos.
+ [Back to the office] -> office

=== kranz ===
# image: kranz
Kranz Antiques is a tiny shop on a crooked street in the Bohemian District. It is full of old clocks, lamps, teacups and stuffed birds. Every clock shows a different time, and they all tick at once.
Old Frau Kranz opens her money box to show you.
"Look. Two hundred and twelve Kronen. That's all the money I have in the shop. I couldn't buy a violin like that even if I sold everything in this shop."
# note: Kranz Antiques: a tiny shop with only 212 Kronen in the money box.
+ [Back to the office] -> office

=== gruber ===
# image: gruber
Gruber Pawn and Loan is a big shop in the Industrial Quarter, between a tyre factory and a laundry. It has iron bars on the windows. Inside, there are shelves to the ceiling, full of watches, radios, tools, typewriters and guitars. Each one has a little paper ticket with a number on it.
Herr Gruber stands behind the counter, chewing an unlit cigar.
"I buy anything, detective. Anything. And I pay cash." He smiles. "But no, I haven't seen any violin."
Behind him, there is a big iron safe and a door to a back room.
# note: Gruber Pawn and Loan: a big shop. The owner buys anything and pays cash.
+ [Back to the office] -> office

=== golden_anchor ===
# image: golden_anchor
The Golden Anchor Pawnbrokers is right next to the Commercial Harbour. Sailors bring things here from all over the world, and the shop is full of them: drums from Africa, clocks from Switzerland, old sea maps, a stuffed crocodile and three accordions.
The owner, Herr Petrovic, wears a smart grey suit and a gold ring with a blue stone.
"Many instruments come through my shop," he says. "I buy them, I keep them safe, and I sell them when the price is right. But Richter's violin? I've only seen it in the newspaper."
Behind the shop, a back door opens straight onto the harbour.
# note: The Golden Anchor: a big pawn shop by the harbour. The owner buys instruments and keeps them until the price is right.
+ [Back to the office] -> office

// -----------------------------------------------------
// QUESTION 3
// -----------------------------------------------------
=== q3_prompt ===
# image: office_evening
You have visited all six shops. Your feet hurt. You sit at your desk with a coffee and read your notes again.
-> q3 -> office

=== q3 ===
# question: 3
Question 3: Which shops could have bought the violin?
* [Hofmann & Sons and Musikhaus Rosen]
    You read your notes again. Good shops would know the violin at once, and buying it would finish their business. Herr Hofmann would call the police, and Frau Rosen writes down every seller. Not them.
    -> q3
* [Weidenfeld Auction House]
    You read your notes again. Everything Weidenfeld sells is in a public catalogue with photos, and the newspapers write about it. Not them.
    -> q3
* [Kranz Antiques]
    You read your notes again. Folso said a small shop can't pay for a violin like that, and Frau Kranz has 212 Kronen in her money box. Not her.
    -> q3
* [Gruber Pawn and Loan and the Golden Anchor]
    Yes. Two big pawn shops that buy anything, pay cash and don't ask questions. And Folso said a fence would hide the violin at the harbour. Time to look at the warehouses.
    ~ q3_done = true
    ->->

// -----------------------------------------------------
// WAREHOUSES AND QUESTION 4
// -----------------------------------------------------
=== warehouse ===
# image: harbour_warehouses
You take the tram down to the Commercial Harbour. Big ships from every corner of the world are unloading coffee, timber, oranges and bananas. Cranes swing over your head. Seagulls scream and fight over fish. The air smells of salt, tar and the sea.
Long rows of brick warehouses stand along the water. At the biggest one, Seeberg Harbour Storage, a clerk with ink on his fingers and a pencil behind his ear lets you read the list of everyone who rented a locker this week.
-> ledger -> q4

=== ledger ===
# note: Seeberg Harbour Storage: lockers rented this week (see the list).
SEEBERG HARBOUR STORAGE: NEW RENTALS THIS WEEK
Locker 3: Baltic Fish Company. With ice.
Locker 9: The Golden Anchor Pawnbrokers.
Locker 14: Vogel Furniture.
Locker 22: Gruber Pawn and Loan.
Locker 27: The Golden Anchor Pawnbrokers. Extra seals against damp air and sea salt.
Locker 31: Herr P. Lang (private).
->->

=== q4 ===
# question: 4
# input: locker_guess
Question 4: Which locker has the violin? Type the locker number.
+ [Open the locker] -> q4_check
+ [Read the list again] -> ledger -> q4

=== q4_check ===
{
- locker_guess == 27:
    -> solved
- locker_guess == 3:
    The clerk opens locker 3. A wave of cold air comes out. It is full of ice and boxes of fish. No violin here.
- locker_guess == 9:
    The clerk opens locker 9. It is full of old radios, clocks and a rocking horse. No violin here.
- locker_guess == 14:
    The clerk opens locker 14. It is full of chairs and tables wrapped in blankets. No violin here.
- locker_guess == 22:
    The clerk opens locker 22. It is full of bicycles and sewing machines. No violin here.
- locker_guess == 31:
    The clerk opens locker 31. It is full of old furniture and boxes of books. No violin here.
- else:
    The clerk checks his list. "There's no locker with that number this week, detective."
}
-> q4

=== solved ===
~ q4_done = true
# image: locker_violin
The clerk opens locker 27. It is different from the others. The door has a thick rubber seal, and inside, the air is cool and dry. There are little bags of crystals on every shelf to soak up any damp in the air.
On the middle shelf, wrapped in a soft wool blanket, lies a plain black violin case.
You open it carefully. There it is: Elias Richter's violin, golden-brown and shining, safe and dry.
You found the violin. But who stole it? The case is not over yet.
TO BE CONTINUED
-> END
