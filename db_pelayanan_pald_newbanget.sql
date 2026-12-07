USE db_pelayanan_pald;
SET FOREIGN_KEY_CHECKS = 0;

drop table if exists TABEL_PELANGGAN;

drop table if exists TABEL_PENGADUAN;

drop table if exists TABEL_PENGADUAN_FILE;

drop table if exists TABEL_PENGADUAN_FILE_ITEM;

drop table if exists TABEL_PENGADUAN_NOMOR;

drop table if exists TABEL_USER;

/*==============================================================*/
/* Table: TABEL_PELANGGAN                                       */
/*==============================================================*/
create table TABEL_PELANGGAN
(
   ID_PELANGGAN         varchar(255) not null,
   NO_KONTAK_PDAM       varchar(255),
   NAMA_PELANGGAN       varchar(255) not null,
   NO_HP                varchar(255) not null,
   ALAMAT               varchar(255) not null,
   CREATED_AT           datetime,
   primary key (ID_PELANGGAN)
);

/*==============================================================*/
/* Table: TABEL_PENGADUAN                                       */
/*==============================================================*/
create table TABEL_PENGADUAN
(
   ID_PENGADUAN         varchar(255) not null,
   ID_PELANGGAN         varchar(255) not null,
   ID_CS                varchar(255) not null,
   ID_OPERATOR          varchar(255),
   KELUHAN              varchar(255) not null,
   STATUS               varchar(255) not null,
   LATITUDE             varchar(255),
   LONGITUDE            varchar(255),
   SALURAN_KELUHAN      ENUM('Datang Langsung', 'Via Telepon', 'Temuan Lapangan') not null,
   SUMBER_ADUAN         ENUM('Pelanggan', 'Non Pelanggan') not null,
   TANGGAL_DITERIMA     datetime not null,
   TANGGAL_DIPROSES     datetime,
   TANGGAL_SELESAI      datetime,
   CREATED_AT           datetime,
   UPDATED_AT           datetime,
   primary key (ID_PENGADUAN)
);

/*==============================================================*/
/* Table: TABEL_PENGADUAN_FILE                                  */
/*==============================================================*/
create table TABEL_PENGADUAN_FILE
(
   ID_PENGADUAN         varchar(255) not null,
   DOKUMEN_LAPORAN_NAMA varchar(255),
   DOKUMEN_LAPORAN_MIME varchar(255),
   DOKUMEN_LAPORAN_DATA longblob,
   FOTO_KELUHAN_NAMA    varchar(255),
   FOTO_KELUHAN_MIME    varchar(255),
   FOTO_KELUHAN_DATA    longblob,
   key AK_IDENTIFIER_1 (ID_PENGADUAN)
);

/*==============================================================*/
/* Table: TABEL_PENGADUAN_FILE_ITEM                             */
/*==============================================================*/
create table TABEL_PENGADUAN_FILE_ITEM
(
   ID_FILE              varchar(255) not null,
   ID_PENGADUAN         varchar(255) not null,
   JENIS_FILE           varchar(255) not null,
   NAMA_FILE            varchar(255) not null,
   MIME_TYPE            varchar(255) not null,
   FILE_DATA            longblob not null,
   CREATED_AT           datetime not null,
   primary key (ID_FILE)
);

/*==============================================================*/
/* Table: TABEL_PENGADUAN_NOMOR                                 */
/*==============================================================*/
create table TABEL_PENGADUAN_NOMOR
(
   NOMOR_PENGADUAN      int not null,
   ID_PENGADUAN         varchar(255) not null,
   primary key (NOMOR_PENGADUAN)
);

/*==============================================================*/
/* Table: TABEL_USER                                            */
/*==============================================================*/
create table TABEL_USER
(
   ID_USER              varchar(255) not null,
   NAMA_USER            varchar(255) not null,
   EMAIL                varchar(255) not null,
   USERNAME             varchar(100) not null,
   PASSWORD             varchar(255) not null,
   ROLE                 ENUM('Super Admin', 'CS', 'Operator', 'Pengawas') not null,
   CREATED_AT           datetime,
   primary key (ID_USER)
);

alter table TABEL_PENGADUAN add constraint FK_CS_MENERIMA foreign key (ID_CS)
      references TABEL_USER (ID_USER) on delete restrict on update restrict;

alter table TABEL_PENGADUAN add constraint FK_MENGAJUKAN foreign key (ID_PELANGGAN)
      references TABEL_PELANGGAN (ID_PELANGGAN) on delete restrict on update restrict;

alter table TABEL_PENGADUAN add constraint FK_OP_MENANGANI foreign key (ID_OPERATOR)
      references TABEL_USER (ID_USER) on delete restrict on update restrict;

alter table TABEL_PENGADUAN add constraint FK_RELATIONSHIP_1 foreign key (ID_PENGADUAN)
      references TABEL_PENGADUAN_FILE_ITEM (ID_FILE) on delete restrict on update restrict;

alter table TABEL_PENGADUAN_FILE add constraint FK_MEMILIKI_BERKAS foreign key (ID_PENGADUAN)
      references TABEL_PENGADUAN (ID_PENGADUAN) on delete restrict on update restrict;

alter table TABEL_PENGADUAN_FILE_ITEM add constraint FK_MEMILIKI_LAMPIRAN foreign key (ID_PENGADUAN)
      references TABEL_PENGADUAN (ID_PENGADUAN) on delete restrict on update restrict;

alter table TABEL_PENGADUAN_NOMOR add constraint FK_MEMILIKI_NOMOR foreign key (ID_PENGADUAN)
      references TABEL_PENGADUAN (ID_PENGADUAN) on delete restrict on update restrict;
      
SET FOREIGN_KEY_CHECKS = 1;

