create table if not EXISTS performers (
	ID SERIAL primary key,
	Name text,
	performers text
);

create table if not EXISTS album (
	ID SERIAL primary key,
	Name text,
	date integer
);

create table if not EXISTS track (
	ID SERIAL primary key,
	Name text,
	Duration numeric,
	AlbumID integer references album(ID)
);

create table if not exists genre (
	ID SERIAL primary key,
	GenreName text
);

create table if not EXISTS genre_performers (
	ID SERIAL primary key,
	GenreID integer references genre(ID),
	PerformersID integer references performers(ID)
);

create table if not EXISTS digets(
	ID SERIAL primary key,
	Name text,
	Date integer
);

create table if not EXISTS performers_album (
	ID SERIAL primary key,
	PerformersID integer references performers(ID),
	AlbumID integer references album(ID)
);

create table if not EXISTS digets_composition(
	ID SERIAL primary key,
	DigetsID integer references digets(ID),
	TrackID integer references track(ID)
);