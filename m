Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795920956;
	b=1liBK7zAfU4GnGd9LOf4/7r0POwGBqJ/50zFdO85aA2ukY2kBtpy5ozGyAqBS8sXkGoR
	 vPnDsn5+4zPI0DnqC1YJzC+3D2JArA7UtpndsJ8+6AirAEvYokMBa//w8wgskC+Ccji6S
	 csP1gAEVO+KcLqTlANJMZ3/zmX28hTGKth4jPf7Ae9l9eht0rzBg09TvUGT3iYt+kSb0M
	 ZaaK3Vul2qo1LK2uttsFqyuFSkx9+Rq36k/zBZtuBgZFOExQeIeMxhkcQ47KHQUP3tjql
	 3N+4mahCLh9yv/BWiygsPcLygddz7zjTWUbywgX5+se8VQz6Nib6CdHRN13vNXVMIkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795920956;
	h=DMARC-Filter:DKIM-Signature:Mime-Version:Reply-To:To:Date:
	 X-Lms-Return-Path:In-Reply-To:X-Original-From:References:User-Agent:
	 Received:From:Subject:Message-Id:Content-Type:
	 Content-Transfer-Encoding;
	bh=oKQ7JqwsSzDPKiTmcmDhmfKM0Bh27htu2ZZ2lMEYy44=;
	b=tLsaals9XlFsxkJxWhg+ZoRnzneoKuRL8UcTh5jkK3Lk2Su2SwDWNc+KdbmCSGLJZOTy
	 0PGrYCyghul1mJ8q0F2CbpTnztBVcwX8OJehFmFvqfVo21RfkQrCqkL3K/8iU2azkLABl
	 rPdDXMfdF2vWXBgVlwRYyOG5QbJ2Kehp5hRuErHo5RnW4500i+anwgZQfzWy9DOZ3m75l
	 OD5sFs0KJ0ZQNOA5jhk7XAY5uDKLXim8gqPbMJbDwD2oB2vWUrLlrSRdVGhUtWgO1hAaF
	 RWwMMWmfBmZEbKeyszzQA0Sf7pJtQMU/rc7zkwEcPk90IhAMy39PDm0m+Omgi6aVgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=NOqvGHu9;
	arc=none smtp.remote-ip=209.127.231.56
Received: from va-2-56.ptr.blmpb.com (va-2-56.ptr.blmpb.com [209.127.231.56])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69DC5606A31C
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 02:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69DC5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fygo-io.20200929.dkim.larksuite.com header.i=@fygo-io.20200929.dkim.larksuite.com header.a=rsa-sha256 header.s=s1 header.b=NOqvGHu9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=fygo-io.20200929.dkim.larksuite.com; t=1795920947;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=oKQ7JqwsSzDPKiTmcmDhmfKM0Bh27htu2ZZ2lMEYy44=;
 b=NOqvGHu9y4py693b9cif9NZ/z67kI35+Ymdt6lWQH///bImiD56y3nDnf7EXEqS4EW38OL
 1BajBBPiHEAdzA4MTcXllbbhda0tsyL0cWieITonHIxn4jTcx93IBfLgzpWp7L6sDW0lJK
 /MMjEJghsAQQilRUDyKSgTHNJ3X97V/cSP3PdB1pu6kPFBo22ELM4tPr5WJfBiO7DvZxRv
 aghDAOtA0Vf4BLKtV3wHp8zHRQWSK1P5y4LzFFGRyTwgfIRLJYvk6vorlZI7RUruZ40dq8
 dmXaQXb/atSDX6MLgjzE1UoozUnu4LE9nGvXqOFzp7kaAtC0vGFvkaMdg/gEqg==
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Reply-To: yukuai@fygo.io
To: "Herman Semenoff" <germanaizek0@gmail.com>, "Song Liu" <song@kernel.org>, 
	"Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
Date: Sun, 29 Nov 2026 10:55:42 +0800
X-Lms-Return-Path: <lba+26b0b9433+497367+vger.kernel.org+yukuai@fygo.io>
In-Reply-To: <CAMnMt5bHeL-yk4hHmUYDC0yq6V5mxj8smkCPyGqjV-YnUBQ-xA@mail.gmail.com>
X-Original-From: yu kuai <yukuai@fygo.io>
References: <CAMnMt5bHeL-yk4hHmUYDC0yq6V5mxj8smkCPyGqjV-YnUBQ-xA@mail.gmail.com>
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.104] ([39.182.0.140]) by smtp.larksuite.com with ESMTPS; Sun, 29 Nov 2026 02:55:46 +0000
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH v2] md/raid0: optimize stripe mapping with bitwise shifts for power-of-2 devices
Message-Id: <b7ddf341-a25b-487e-9d20-1092b6ea8d7a@fygo.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi,

=E5=9C=A8 2026/11/22 1:25, Herman Semenoff =E5=86=99=E9=81=93:
>  From 450ebc4be1d31f25855c6771e67d27718ab6540f Mon Sep 17 00:00:00 2001
> From: Herman Semenoff <GermanAizek@yandex.ru>
> Date: Sun, 8 Nov 2026 22:43:29 +0300
> Subject: [PATCH v2] md/raid0: optimize stripe mapping with bitwise
> shifts for power-of-2 devices
>
> In drivers/md/raid0.c, map_sector() performs two 64-bit integer divisions
> (sector_div) on every submitted bio:
>    1. sector_div(chunk, zone->nb_dev << chunksect_bits) to compute the ch=
unk
>       offset within the member device.
>    2. sector_div(sector, zone->nb_dev) to select the target member disk.
>
> For ultra-low latency solid-state storage devices, such as Intel Optane
> (3D XPoint NVMe SSDs) capable of sub-10us latencies and multi-million IOP=
S,
> these un-pipelined 64-bit division instructions create unnecessary CPU
> pipeline stalls and latency overhead in the I/O submission hot path.
>
> When the number of member devices in a strip zone is a power of two
> (e.g., 2, 4, 8, 16 disks, which is the predominant configuration for
> NVMe arrays), both divisions can be replaced with bitwise shifts and
> masks:
>    - chunk >>=3D (zone->nb_dev_shift + chunksect_bits)
>    - disk_idx =3D sector & (zone->nb_dev - 1)
>    - *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk
>
> Store nb_dev_shift (ilog2(zone->nb_dev)) in struct strip_zone during zone
> initialization when is_power_of_2(zone->nb_dev) is true, or -1 otherwise.
> If nb_dev_shift is non-negative and chunk_sects is a power of two, fast
> bitwise math is used with zero divisions. Arrays with non-power-of-2 disk
> counts fall back to the existing sector_div() path without any behavior
> or compatibility change.
>
> In addition, annotate the bio split check in raid0_make_request() with
> unlikely(), as standard MD devices already enforce chunk_sectors limits
> via bio_split_to_limits() in md_submit_bio().
>
> Tested on an 8-disk Intel Optane Memory M10 (MEMPEK1J016GAD) RAID0 array:
>    - Random 4K read QD1 latency:  avg lat 22.06 us -> 21.10 us (-4.4%)
>    - Random 4K read QD1 IOPS:     42.6k IOPS       -> 44.6k IOPS (+4.7%)
>    - Random 4K read QD32x8 IOPS:  1.11M IOPS       -> 1.72M IOPS (+54.5%)
>    - Non-power-of-2 disk arrays:  unaffected, identical fallback path
>
> Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
> Signed-off-by: Herman Semenoff <GermanAizek@aizekgroup.ru>
> ---
>   drivers/md/raid0.c | 26 +++++++++++++++++++-------
>   drivers/md/raid0.h |  1 +
>   2 files changed, 20 insertions(+), 7 deletions(-)

This patch is still unacceptable, the format problem is still the same as v=
1.

>
> diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
> index 35e103f0c2c3..aeb305077a5e 100644
> --- a/drivers/md/raid0.c
> +++ b/drivers/md/raid0.c
> @@ -207,6 +207,8 @@ static int create_strip_zones(struct mddev *mddev,
> struct r0conf **private_conf)
>    }
>    zone->nb_dev =3D cnt;
>    zone->zone_end =3D smallest->sectors * cnt;
> + zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
> +     ilog2(zone->nb_dev) : -1;
>
>    curr_zone_end =3D zone->zone_end;
>
> @@ -246,6 +248,8 @@ static int create_strip_zones(struct mddev *mddev,
> struct r0conf **private_conf)
>    }
>
>    zone->nb_dev =3D c;
> + zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
> +     ilog2(zone->nb_dev) : -1;
>    sectors =3D (smallest->sectors - zone->dev_start) * c;
>    pr_debug("md/raid0:%s: zone->nb_dev: %d, sectors: %llu\n",
>    mdname(mddev),
> @@ -330,6 +334,7 @@ static struct md_rdev *map_sector(struct mddev
> *mddev, struct strip_zone *zone,
>    struct r0conf *conf =3D mddev->private;
>    int raid_disks =3D conf->strip_zone[0].nb_dev;
>    unsigned int chunk_sects =3D mddev->chunk_sectors;
> + unsigned int disk_idx;
>
>    if (is_power_of_2(chunk_sects)) {
>    int chunksect_bits =3D ffz(~chunk_sects);
> @@ -338,21 +343,28 @@ static struct md_rdev *map_sector(struct mddev
> *mddev, struct strip_zone *zone,
>    sector >>=3D chunksect_bits;
>    /* chunk in zone */
>    chunk =3D *sector_offset;
> - /* quotient is the chunk in real device*/
> - sector_div(chunk, zone->nb_dev << chunksect_bits);
> - } else{
> + if (zone->nb_dev_shift >=3D 0) {
> + chunk >>=3D (zone->nb_dev_shift + chunksect_bits);
> + disk_idx =3D sector & (zone->nb_dev - 1);
> + } else {
> + /* quotient is the chunk in real device*/
> + sector_div(chunk, zone->nb_dev << chunksect_bits);
> + disk_idx =3D sector_div(sector, zone->nb_dev);
> + }
> + *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk;
> + } else {
>    sect_in_chunk =3D sector_div(sector, chunk_sects);
>    chunk =3D *sector_offset;
>    sector_div(chunk, chunk_sects * zone->nb_dev);
> + disk_idx =3D sector_div(sector, zone->nb_dev);
> + *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
>    }
>    /*
>    *  position the bio over the real device
>    *  real sector =3D chunk in device + starting of zone
>    * + the position in the chunk
>    */
> - *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
> - return conf->devlist[(zone - conf->strip_zone)*raid_disks
> -     + sector_div(sector, zone->nb_dev)];
> + return conf->devlist[(zone - conf->strip_zone) * raid_disks + disk_idx]=
;
>   }
>
>   static sector_t raid0_size(struct mddev *mddev, sector_t sectors, int
> raid_disks)
> @@ -616,7 +628,7 @@ static bool raid0_make_request(struct mddev
> *mddev, struct bio *bio)
>    ? (sector & (chunk_sects-1))
>    : sector_div(sector, chunk_sects));
>
> - if (sectors < bio_sectors(bio)) {
> + if (unlikely(sectors < bio_sectors(bio))) {
>    bio =3D bio_submit_split_bioset(bio, sectors,
>         &mddev->bio_set);
>    if (!bio)
> diff --git a/drivers/md/raid0.h b/drivers/md/raid0.h
> index 8cc761ca7423..70b73511fb14 100644
> --- a/drivers/md/raid0.h
> +++ b/drivers/md/raid0.h
> @@ -7,6 +7,7 @@ struct strip_zone {
>    sector_t dev_start; /* Zone offset in real dev (in sectors) */
>    int nb_dev; /* # of devices attached to the zone */
>    int disk_shift; /* start disk for the original layout */
> + int nb_dev_shift; /* log2(nb_dev) if power of 2, else -1 */
>   };
>
>   /* Linux 3.14 (20d0189b101) made an unintended change to

--=20
Thanks,
Kuai
