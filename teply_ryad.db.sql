BEGIN TRANSACTION;
CREATE TABLE IF NOT EXISTS "categories" (
	"category_id"	INTEGER NOT NULL,
	"name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("category_id")
);
CREATE TABLE IF NOT EXISTS "manufacturers" (
	"manufacturer_id"	INTEGER NOT NULL,
	"name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("manufacturer_id")
);
CREATE TABLE IF NOT EXISTS "order_items" (
	"order_number"	INTEGER NOT NULL,
	"stock_item_id"	INTEGER NOT NULL,
	"quantity"	INTEGER NOT NULL,
	"unit_price"	NUMERIC NOT NULL,
	PRIMARY KEY("order_number","stock_item_id"),
	FOREIGN KEY("order_number") REFERENCES "orders"("order_number"),
	FOREIGN KEY("stock_item_id") REFERENCES "stock_items"("stock_item_id")
);
CREATE TABLE IF NOT EXISTS "orders" (
	"order_number"	INTEGER NOT NULL,
	"order_date"	TEXT NOT NULL,
	"user_id"	INTEGER NOT NULL,
	PRIMARY KEY("order_number"),
	FOREIGN KEY("user_id") REFERENCES "users"("user_id")
);
CREATE TABLE IF NOT EXISTS "products" (
	"product_id"	INTEGER NOT NULL,
	"name"	TEXT NOT NULL,
	"subcategory_id"	INTEGER NOT NULL,
	"manufacturer_id"	INTEGER NOT NULL,
	"image_path"	TEXT NOT NULL,
	"description"	TEXT,
	"composition"	TEXT,
	"catalog_price"	NUMERIC,
	PRIMARY KEY("product_id"),
	FOREIGN KEY("manufacturer_id") REFERENCES "manufacturers"("manufacturer_id"),
	FOREIGN KEY("subcategory_id") REFERENCES "subcategories"("subcategory_id")
);
CREATE TABLE IF NOT EXISTS "roles" (
	"role_id"	INTEGER NOT NULL,
	"name"	TEXT NOT NULL UNIQUE,
	PRIMARY KEY("role_id")
);
CREATE TABLE IF NOT EXISTS "sizes" (
	"size_id"	INTEGER NOT NULL,
	"size"	INTEGER NOT NULL UNIQUE,
	PRIMARY KEY("size_id")
);
CREATE TABLE IF NOT EXISTS "stock_items" (
	"stock_item_id"	INTEGER NOT NULL,
	"product_id"	INTEGER NOT NULL,
	"size_id"	INTEGER NOT NULL,
	"available_quantity"	INTEGER NOT NULL,
	UNIQUE("product_id","size_id"),
	PRIMARY KEY("stock_item_id"),
	FOREIGN KEY("product_id") REFERENCES "products"("product_id"),
	FOREIGN KEY("size_id") REFERENCES "sizes"("size_id")
);
CREATE TABLE IF NOT EXISTS "subcategories" (
	"subcategory_id"	INTEGER NOT NULL,
	"category_id"	INTEGER NOT NULL,
	"name"	TEXT NOT NULL,
	UNIQUE("category_id","name"),
	PRIMARY KEY("subcategory_id"),
	FOREIGN KEY("category_id") REFERENCES "categories"("category_id")
);
CREATE TABLE IF NOT EXISTS "users" (
	"user_id"	INTEGER NOT NULL,
	"last_name"	TEXT NOT NULL,
	"first_name"	TEXT NOT NULL,
	"patronymic"	TEXT NOT NULL,
	"login"	TEXT NOT NULL UNIQUE,
	"role_id"	INTEGER NOT NULL,
	PRIMARY KEY("user_id"),
	FOREIGN KEY("role_id") REFERENCES "roles"("role_id")
);
INSERT INTO "categories" ("category_id","name") VALUES (1,'Женская верхняя одежда');
INSERT INTO "categories" ("category_id","name") VALUES (2,'Мужская верхняя одежда');
INSERT INTO "categories" ("category_id","name") VALUES (3,'Детская верхняя одежда');
INSERT INTO "manufacturers" ("manufacturer_id","name") VALUES (1,'Северная нить');
INSERT INTO "manufacturers" ("manufacturer_id","name") VALUES (2,'Верхний ветер');
INSERT INTO "manufacturers" ("manufacturer_id","name") VALUES (3,'Рябиновый цех');
INSERT INTO "manufacturers" ("manufacturer_id","name") VALUES (4,'Тканый берег');
INSERT INTO "manufacturers" ("manufacturer_id","name") VALUES (5,'Линия облаков');
INSERT INTO "manufacturers" ("manufacturer_id","name") VALUES (6,'Яркий карман');
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1001,2,1,12742.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1001,20,1,8242.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1001,69,2,6367.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1002,40,1,14242.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1002,81,1,2992.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1002,34,1,5617.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1003,12,1,13492.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1003,7,1,11617.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1003,76,1,5467.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1004,41,1,18990);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1004,47,1,12742.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1004,73,1,6742.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1005,15,1,11242.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1005,31,2,5992.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1005,84,1,3217.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1005,95,1,11242.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1006,21,1,6742.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1006,82,1,3990);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1006,4,1,16990);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1007,57,1,10867.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1007,51,1,11617.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1007,70,2,8490);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1008,66,1,5242.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1008,61,1,6217.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1008,90,1,4192.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1009,16,1,14990);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1009,93,1,3667.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1009,9,1,10117.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1009,48,1,9742.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1010,11,2,13492.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1010,37,1,4867.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1010,75,1,5467.5);
INSERT INTO "order_items" ("order_number","stock_item_id","quantity","unit_price") VALUES (1011,87,1,3442.5);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1001,'2027-03-05',12);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1002,'2027-03-18',13);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1003,'2027-03-31',14);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1004,'2027-04-01',15);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1005,'2027-04-07',16);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1006,'2027-04-14',17);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1007,'2027-04-23',18);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1008,'2027-04-30',19);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1009,'2027-05-01',20);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1010,'2027-05-08',14);
INSERT INTO "orders" ("order_number","order_date","user_id") VALUES (1011,'2027-05-12',21);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (1,'Пуховик «Зимний сад»',1,1,'Images/IMG_W01.png','Молочный удлинённый пуховик с высоким воротником и съёмным капюшоном.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (2,'Пуховик «Тихий снег»',1,2,'Images/IMG_W02.png','Графитовый стёганый пуховик до колена со скрытой двусторонней молнией.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',15490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (3,'Пуховик «Морошка»',1,3,'Images/IMG_W03.png','Терракотовый укороченный пуховик с объёмным воротником и боковыми карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',13490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (4,'Пальто «Старая набережная»',2,4,'Images/IMG_W04.png','Песочное двубортное пальто длины миди с лацканами и поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',17990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (5,'Пальто «Синий туман»',2,5,'Images/IMG_W05.png','Пальто василькового цвета прямого кроя с потайной застёжкой.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',14990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (6,'Пальто «Каштан»',2,3,'Images/IMG_W06.png','Шоколадное пальто-халат со спущенным плечом и широким поясом.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (7,'Тренч «Апрельский ветер»',3,4,'Images/IMG_W07.png','Бежевый тренч с двойным рядом пуговиц, поясом и отлетной кокеткой.','Верх: хлопок 65%, полиэстер 35%. Подкладка: полиэстер 100%.',10990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (8,'Плащ «Мелкий дождь»',3,5,'Images/IMG_W08.png','Серо-голубой плащ с капюшоном и проклеенными швами на плечах.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',8990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (9,'Парка «Сосновый бор»',4,1,'Images/IMG_W09.png','Тёмно-зелёная утеплённая парка с кулиской на талии и клапанами карманов.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',12990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (10,'Парка «Дальний склон»',4,2,'Images/IMG_W10.png','Удлинённая парка лилового цвета с ветрозащитной планкой и трикотажными манжетами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',13990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (11,'Куртка «Первый иней»',5,3,'Images/IMG_W11.png','Светло-серая стёганая куртка с воротником-стойкой и тонким утеплителем.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',7990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (12,'Куртка «Переулок»',5,4,'Images/IMG_W12.png','Индиговая куртка из плотного хлопка с накладными нагрудными карманами.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',7490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (13,'Куртка «Белая чайка»',5,5,'picture.png','Молочная лёгкая куртка с резинкой по низу и карманами на молнии.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (14,'Пуховик «Полярная станция»',6,1,'Images/IMG_M01.png','Чёрный удлинённый пуховик с регулируемым капюшоном и крупными карманами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',18990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (15,'Пуховик «Тёмный лёд»',6,2,'Images/IMG_M02.png','Тёмно-синий пуховик прямого кроя с высоким воротником и эластичными манжетами.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',16490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (16,'Пальто «Старый мост»',7,4,'Images/IMG_M03.png','Графитовое однобортное пальто с отложным воротником и шлицей сзади.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',16990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (17,'Пальто «Охра»',7,3,'Images/IMG_M04.png','Короткое двубортное пальто тёплого коричневого цвета с широкими лацканами.','Верх: шерсть 70%, полиэстер 30%. Подкладка: вискоза 55%, полиэстер 45%.',15490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (18,'Парка «Таёжный тракт»',8,1,'Images/IMG_M05.png','Оливковая зимняя парка с регулируемой талией и четырьмя карманами.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (19,'Парка «Дальний рейс»',8,2,'Images/IMG_M06.png','Тёмно-серая утеплённая парка с удлинённой спинкой и съёмным капюшоном.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',14490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (20,'Плащ «Городской дождь»',9,5,'Images/IMG_M07.png','Тёмно-синий плащ до колена с закрытой молнией и глубоким капюшоном.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',9990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (21,'Куртка «Гавань»',10,4,'Images/IMG_M08.png','Коричневая хлопковая куртка с отложным воротником и внутренним карманом.','Верх: хлопок 98%, эластан 2%. Подкладка: полиэстер 100%.',8290);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (22,'Куртка «Встречный ветер»',10,2,'Images/IMG_M09.png','Графитовая лёгкая куртка на молнии со стойкой и регулировкой низа.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',6990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (23,'Пуховик «Снежный фонарь»',11,6,'Images/IMG_K01.png','Жёлтый пуховик со съёмным капюшоном и светоотражателями на рукавах.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8490);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (24,'Пуховик «Черничный лёд»',11,1,'Images/IMG_K02.png','Фиолетовый удлинённый пуховик с трикотажными манжетами и высоким воротником.','Верх и подкладка: полиэстер 100%. Наполнитель: пух 80%, перо 20%.',8990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (25,'Парка «Лесная тропа»',12,6,'Images/IMG_K03.png','Зелёная утеплённая парка с кулиской и карманами на кнопках.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7290);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (26,'Парка «Красный клён»',12,3,'Images/IMG_K04.png','Бордовая парка с капюшоном и светоотражающей полосой на спинке.','Верх: хлопок 65%, полиэстер 35%. Подкладка и утеплитель: полиэстер 100%.',7690);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (27,'Дождевик «Лужи»',13,6,'Images/IMG_K05.png','Ярко-синий непромокаемый плащ с капюшоном, кнопками и клапаном на спинке.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',3990);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (28,'Дождевик «Капля»',13,5,'Images/IMG_K06.png','Мятный непромокаемый плащ с удлинённой спинкой и карманами под клапанами.','Верх: нейлон 100% с полиуретановым покрытием. Подкладка: полиэстер 100%.',4290);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (29,'Куртка «Бумажный змей»',14,6,'Images/IMG_K07.png','Лёгкая двухцветная куртка с бирюзовым верхом, серым низом и капюшоном.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4590);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (30,'Куртка «Рыжий ёж»',14,3,'Images/IMG_K08.png','Оранжевая стёганая куртка с тонким утеплителем и молнией до подбородка.','Верх: полиэстер 100%. Подкладка: нейлон 100%. Утеплитель: полиэстер 100%.',5590);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (31,'Куртка «Синяя птица»',14,5,'picture.png','Лёгкая куртка небесно-голубого цвета с эластичными манжетами.','Верх: полиэстер 100%. Подкладка: полиэстер 100%.',4890);
INSERT INTO "products" ("product_id","name","subcategory_id","manufacturer_id","image_path","description","composition","catalog_price") VALUES (32,'Парка «Старый кордон»',8,1,'picture.png',NULL,NULL,NULL);
INSERT INTO "roles" ("role_id","name") VALUES (1,'Администратор');
INSERT INTO "roles" ("role_id","name") VALUES (2,'Менеджер');
INSERT INTO "roles" ("role_id","name") VALUES (3,'Авторизованный пользователь');
INSERT INTO "sizes" ("size_id","size") VALUES (1,40);
INSERT INTO "sizes" ("size_id","size") VALUES (2,42);
INSERT INTO "sizes" ("size_id","size") VALUES (3,44);
INSERT INTO "sizes" ("size_id","size") VALUES (4,46);
INSERT INTO "sizes" ("size_id","size") VALUES (5,48);
INSERT INTO "sizes" ("size_id","size") VALUES (6,50);
INSERT INTO "sizes" ("size_id","size") VALUES (7,52);
INSERT INTO "sizes" ("size_id","size") VALUES (8,54);
INSERT INTO "sizes" ("size_id","size") VALUES (9,56);
INSERT INTO "sizes" ("size_id","size") VALUES (10,58);
INSERT INTO "sizes" ("size_id","size") VALUES (11,60);
INSERT INTO "sizes" ("size_id","size") VALUES (12,98);
INSERT INTO "sizes" ("size_id","size") VALUES (13,104);
INSERT INTO "sizes" ("size_id","size") VALUES (14,110);
INSERT INTO "sizes" ("size_id","size") VALUES (15,116);
INSERT INTO "sizes" ("size_id","size") VALUES (16,122);
INSERT INTO "sizes" ("size_id","size") VALUES (17,128);
INSERT INTO "sizes" ("size_id","size") VALUES (18,134);
INSERT INTO "sizes" ("size_id","size") VALUES (19,140);
INSERT INTO "sizes" ("size_id","size") VALUES (20,146);
INSERT INTO "sizes" ("size_id","size") VALUES (21,152);
INSERT INTO "sizes" ("size_id","size") VALUES (22,158);
INSERT INTO "sizes" ("size_id","size") VALUES (23,164);
INSERT INTO "sizes" ("size_id","size") VALUES (24,62);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (1,1,2,5);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (2,1,3,8);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (3,1,4,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (4,1,5,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (5,2,3,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (6,2,4,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (7,2,5,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (8,3,1,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (9,3,2,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (10,3,3,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (11,4,2,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (12,4,3,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (13,4,4,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (14,5,3,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (15,5,4,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (16,5,5,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (17,6,4,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (18,6,5,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (19,7,3,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (20,7,4,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (21,8,4,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (22,8,5,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (23,9,3,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (24,9,4,9);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (25,9,5,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (26,9,6,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (27,10,4,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (28,10,5,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (29,10,6,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (30,11,2,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (31,11,3,12);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (32,11,4,8);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (33,12,3,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (34,12,4,8);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (35,12,5,5);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (36,13,2,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (37,13,3,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (38,13,4,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (39,14,6,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (40,14,7,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (41,14,8,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (42,14,9,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (43,15,5,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (44,15,6,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (45,15,7,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (46,16,5,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (47,16,6,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (48,32,7,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (49,16,7,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (50,17,6,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (51,17,7,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (52,17,8,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (53,18,6,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (54,18,7,9);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (55,18,8,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (56,19,9,5);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (57,19,10,8);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (58,19,11,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (59,20,5,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (60,20,6,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (61,21,4,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (62,21,5,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (63,21,6,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (64,22,5,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (65,19,24,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (66,22,6,10);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (67,22,7,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (68,23,13,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (69,23,14,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (70,23,15,9);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (71,23,16,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (72,24,16,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (73,24,17,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (74,24,18,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (75,25,14,5);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (76,25,15,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (77,25,16,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (78,26,18,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (79,26,19,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (80,27,12,4);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (81,27,13,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (82,27,14,8);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (83,28,17,5);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (84,28,18,9);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (85,28,19,6);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (86,29,15,5);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (87,29,16,9);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (88,29,17,7);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (89,30,20,3);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (90,30,21,8);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (91,30,22,5);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (92,31,21,0);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (93,31,22,1);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (94,31,23,2);
INSERT INTO "stock_items" ("stock_item_id","product_id","size_id","available_quantity") VALUES (95,5,8,0);
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (1,1,'Пуховики');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (2,1,'Пальто');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (3,1,'Плащи');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (4,1,'Парки');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (5,1,'Куртки');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (6,2,'Пуховики');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (7,2,'Пальто');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (8,2,'Парки');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (9,2,'Плащи');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (10,2,'Куртки');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (11,3,'Пуховики');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (12,3,'Парки');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (13,3,'Плащи');
INSERT INTO "subcategories" ("subcategory_id","category_id","name") VALUES (14,3,'Куртки');
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (1,'Платонова','Марина','Евгеньевна','mplatonova',1);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (2,'Корнеев','Арсений','Львович','akorneev',1);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (3,'Синицына','Дарья','Андреевна','dsinitsyna',1);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (4,'Рогов','Павел','Денисович','progov',1);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (5,'Филатова','Кира','Сергеевна','kfilatova',2);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (6,'Сафронов','Ярослав','Олегович','ysafronov',2);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (7,'Маслова','Олеся','Викторовна','omaslova',2);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (8,'Зорин','Денис','Аркадьевич','dzorin',2);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (9,'Лапшина','Арина','Ильинична','alapshina',2);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (10,'Буров','Леонид','Игоревич','lburov',2);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (11,'Галкина','Нина','Алексеевна','ngalkina',2);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (12,'Елизарова','Софья','Матвеевна','selizarova',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (13,'Власов','Кирилл','Валерьевич','kvlasov',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (14,'Мельникова','Полина','Степановна','pmelnikova',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (15,'Лебедев','Роман','Григорьевич','rlebedev',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (16,'Белова','Алиса','Ильинична','abelova',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (17,'Юдина','Вероника','Максимовна','vyudina',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (18,'Власов','Константин','Павлович','kpvlasov',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (19,'Селиванов','Михаил','Дмитриевич','mselivanov',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (20,'Барсукова','Инга','Романовна','ibarsukova',3);
INSERT INTO "users" ("user_id","last_name","first_name","patronymic","login","role_id") VALUES (21,'Орехова','Алёна','Игоревна','aorekhova',3);
COMMIT;
