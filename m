Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795982411;
	b=OsFT3tFsG1kXG9nrdaUUCuzNfGKY8daLGbhIN7NtXeTkly5int2bfmPV+XBhy+fu1fhE
	 F9be40lE+Mf50QB1p2w5M4EveT/x/D/TOxklFpZga1QcnMR0s/ZU8VPs0xGSi9jDXRHCm
	 bCZt6br9ghcsTt+Qi8OKf23ptWLQ339pyZHjnyASj+1khimx2lobQbzsAG7FQ6gpH/4ON
	 TEhEMEBH8lKRlIoAgqS8ZTubh5mXSIlgxZrPeONp9ydCUX4orpHJjVMMkiPGEmDFxxbES
	 iqmGyqA0Bat1DolTDCgRhchEwQHFRUHDpEXz8v8mtJF1oCX8Rc1UxWscKkIxElp3w+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
	b=sBFfS0Zuh467FnvTngs6XwjvFZxondsQKHhZkuApIaSopVSdN1OIUpw6suNlNMYxYGbD
	 FkyOx8GhQELCq3YY38I3lkfeqH0zo/iBbvskRBNsfK7Bx8nMui4E3pvE9o4upo+W608iZ
	 TSQUDh+/yjPj1PUt9hRx8G+2nbkwJw5m3+FEB5uIwsFcVM5NhnPxoh7JBr5zKPC67X2W6
	 +kAPIkx2QmA0zKdl0ffMuhCkV0Aq36JYL48oGitmdZb+6FoDG912eegwN81ze02eeCMrI
	 jNfVTI/ZTSGxjDjHxuLU1/RSikX860xEvM6UvcVmf4FTkYATG//fk/tDXZOAX2sFtLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE2TN2dX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E1B2606A323
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 20:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E1B2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xE2TN2dX
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so12194166a12.1
        for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 12:00:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795982409; cv=none;
        d=google.com; s=arc-20260327;
        b=TA1Tfv0+Na2pEHicp4PI2g+1HMH92pwZHZesVhqd1bI4+9FK2pDWfEN9m4QQsE9JtG
         E0ULwiMHH0O65QYKIGHIEFJ+M/iU5NBSYgpogsMuJK1v/ybFy2CCF7ENYQBKnU/sziN3
         MQmSZblOUhw19Izg0MrGpKPeaqeBjOe8T8eWRAoRRSoU/rZ7Z1ERY0ASFu3RZjUw/Qi0
         hZhBR7YhMyNb9+cNUoyCrzUs4GT6P38UGCg56S+PCpxNk0PDgm1GfNir6k/Vk8syTCK/
         aNBanhLRlaHK06Y0qfpkyzvjUmZ2QpvgDMjhi8pkvnEM9+RWnAEv6gB+B+MSr39y5O8C
         zF9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
        fh=XYdnSWdmGDQMj103INWX0mrYKAid1HqnP7z+0n3LSAw=;
        b=eSAwjS7ivH2X320+d8uPaQceX4VFg3lqR6zyb9Almm69kA47LYt4Ac0OPAdFrFaFHE
         EUUpjMjbAjnwNH/xeGEd0v7FPrzueKZXnMidnADeCPh5olk8eYH7XQKsnHJ49zvkqRmU
         EL5/m/eOwtTGel1XEOFtC/nsJD3Xw3BhkZu3NuIcAVLgr2O3tPM2rK0bbZaFjlzDBfbG
         67ufECRTipfUGH5HPbmMnTuFY/cvEh1QwzQVIimQamOnDZOJfUlVHtT4qVpnSyZ3EaDl
         04Prv607IOGEnPwr83aVv3URdTYuUB4DfhI0YBQPBWB0Y39Q9epi5gGxsOzUezg/heqx
         FEUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982409; x=1796587209; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
        b=xE2TN2dX1wvY8j3mibRcE28xn+fN6XMwLV2UsGQo/3y3TV39qd637wT3sMADVI3ZIN
         Q9raruYAHWOpCRDLREtTCvsklC8AocbtlpQlQDaHb510tcd3+A6oHFnNSMn2AHa5VJmO
         Dl9ZlCY9ArmM3fCBPa39CIBdQXZjUgAS1Z6+29ZywAjKahya6yzNVBN64jOrkh4Autsn
         bEZa6ln1+TdVZtLYbNZCei3X/9CboOc0O7h4EEGHl5ebCVMQ7hab4/cYbx519v2FRd2H
         CEdIND81dIGTbz9mKG0uDclVn/l5yM1y1D0zZnjsfS0PF3HKCo9Wjmqp1972S9RH6awh
         XjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982409; x=1796587209;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pRmjCZNnAPmddwYHSvQwz7S1O955copwesYka+5WOCo=;
        b=1o++PBfEpqXQZsTFP+Wuv11Pcaq7vM7QwOVyQ2Yc/k6VlBzCCYroYD++mPWC0F14tj
         g7ci01QiKbbdB75Qb/Avttr99U1Ia/yt/mVXZLro2pLCxZ1J03jDkBM/uVA8NqTrg6fC
         4RJNPhYwPbMvodCXU8bWMhMnhWkeT+N/dLdSnw2iS1Ryh8FctzK70Fjo1e4PXp37pRkx
         BUwx2MI9f7GNEnk4yOkqPJFxS/mcj2pbXHhJt8WbufkJJ6vx0PCf0/hRV2RxacZvSz/g
         xqjvoFOs3hif87L21iE7jB8ySF8TfvTKBHNlaCVwVmlFfRUUoKZSanehXKedDdor8xrF
         VSPg==
X-Forwarded-Encrypted: i=1; AL+hErHQYxB0lVOgdCQpkDS+SEdpwT0Zfpc7hi68BIEvfZZnFmYTyp44B/qPt1VM7P3z8mE9wqhxpWR7ZoTN@vger.kernel.org
X-Gm-Message-State: APuU4Z8YCXNQ7D1rbXuTQXXk7riQuJLMV7LLo5oIXafibWSOwTWuS3N2
	Hb2RQBzBK5LfkVSs50MR5aFssdRUAyYtTnzq/8sd+Vg+0AQIltFdBVIqBBl8UZU7YRxddO78z7z
	vUk3XTZDKdXFUf/PwG0MLFitSzdDpZNA=
X-Gm-Gg: AZFdTZckMCSg24JFXT/On2hEjF40BFcrHjAL9snRc1Sl3qZzUHPLypWfFWoDnM+o05S
	28dXs1vPIwVpIyo7Tb3VO7YA7ZfRsyFVhO1anZtVLHUfK4IdA5zWDvZrr2uY59hOawDXHOrrF5H
	obo8DE2PVAbF7QOPHX8+R18M/afo+SGHLoaZs2mqGjyyaKkNC8uWfNmo+aRX17VuaYGydXqxuZv
	HV4VuBI+JxONTybm75bUmdtKxqcdlfPNXIBYsyZaMFPQ9hHhl7XXCmDYBi52phSolGnuB+XQmWA
	54jxogxf9ZYxvHfC2a1+v1vyeRvU/UXIPpvAwDSUInU5GDkvskVhfQrCvZAnEJ2lVj8+NE/BLWs
	5TE4UQ4rYkYT46TkSdQezntWTsbaUtqZqr4kO7c9WSzpjD+Rv8KXV9sYrX9x6X/UvGxo48qWbP0
	ttUS7NLpPOWEBGLIfOxEL7EEl3dMZ3PweRzEbxBS89V8V2Xadw
X-Received: by 2002:aa7:c710:0:b0:6b8:e848:d004 with SMTP id
 4fb4d7f45d1cf-6ba37e8dec5mr16696906a12.29.1795982408458; Sun, 29 Nov 2026
 12:00:08 -0800 (PST)
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMnMt5bHeL-yk4hHmUYDC0yq6V5mxj8smkCPyGqjV-YnUBQ-xA@mail.gmail.com>
 <b7ddf341-a25b-487e-9d20-1092b6ea8d7a@fygo.io>
In-Reply-To: <b7ddf341-a25b-487e-9d20-1092b6ea8d7a@fygo.io>
From: Herman Semenoff <germanaizek0@gmail.com>
Date: Sun, 29 Nov 2026 23:00:28 +0300
X-Gm-Features: Aa3M54qw5431is0gzFC38nfhLPGpp6pcb89EUPlDDbsvUYvp0Pg2ZEbi7iKMmvI
Message-ID: <CAMnMt5YyTEPpSwWBSE_hvD5oq=o7hOuCc19Msk3F6UMHATd5+Q@mail.gmail.com>
Subject: Re: [PATCH v2] md/raid0: optimize stripe mapping with bitwise shifts
 for power-of-2 devices
To: yukuai@fygo.io
Cc: Song Liu <song@kernel.org>, Li Nan <magiclinan@didiglobal.com>, 
	Xiao Ni <xiao@kernel.org>, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From 450ebc4be1d31f25855c6771e67d27718ab6540f Mon Sep 17 00:00:00 2001
From: Herman Semenoff <GermanAizek@yandex.ru>
Date: Sun, 8 Nov 2026 22:43:29 +0300
Subject: [PATCH v3] md/raid0: use shifts for power-of-2 stripe mapping

map_sector() does two 64-bit divisions (sector_div) for every bio:
the chunk offset on the member device, and the member disk index.
On low-latency NVMe, those divisions stall the submission path.

When a strip zone has a power-of-two device count and the chunk
size is a power of two, replace both divisions with a shift and a
mask. Store ilog2(nb_dev) in strip_zone->nb_dev_shift, or -1 when
nb_dev is not a power of two. Other layouts keep sector_div().

Also mark the bio split in raid0_make_request() unlikely(). The
usual path already splits bios in md_submit_bio().

Tested on an 8-disk Intel Optane Memory M10 RAID0 array:
  Random 4K read QD1 latency: 22.06 us -> 21.10 us (-4.4%)
  Random 4K read QD1 IOPS:    42.6k -> 44.6k (+4.7%)
  Random 4K read QD32x8 IOPS: 1.11M -> 1.72M (+54.5%)
Non-power-of-2 arrays use the same fallback path as before.

Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
Signed-off-by: Herman Semenoff <GermanAizek@aizekgroup.ru>
---
v3:
- Shorten the subject and rewrap the message at 72 columns.
- Keep diff lines short so a mailer cannot split hunk headers.

 drivers/md/raid0.c | 27 ++++++++++++++++++++-------
 drivers/md/raid0.h |  1 +
 2 files changed, 21 insertions(+), 7 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index 35e103f0c2c3..f0d650f8f44e 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -207,6 +207,8 @@
  }
  zone->nb_dev =3D cnt;
  zone->zone_end =3D smallest->sectors * cnt;
+ zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
+     ilog2(zone->nb_dev) : -1;

  curr_zone_end =3D zone->zone_end;

@@ -246,6 +248,8 @@
  }

  zone->nb_dev =3D c;
+ zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
+     ilog2(zone->nb_dev) : -1;
  sectors =3D (smallest->sectors - zone->dev_start) * c;
  pr_debug("md/raid0:%s: zone->nb_dev: %d, sectors: %llu\n",
  mdname(mddev),
@@ -330,6 +334,7 @@
  struct r0conf *conf =3D mddev->private;
  int raid_disks =3D conf->strip_zone[0].nb_dev;
  unsigned int chunk_sects =3D mddev->chunk_sectors;
+ unsigned int disk_idx;

  if (is_power_of_2(chunk_sects)) {
  int chunksect_bits =3D ffz(~chunk_sects);
@@ -338,20 +343,28 @@
  sector >>=3D chunksect_bits;
  /* chunk in zone */
  chunk =3D *sector_offset;
- /* quotient is the chunk in real device*/
- sector_div(chunk, zone->nb_dev << chunksect_bits);
- } else{
+ if (zone->nb_dev_shift >=3D 0) {
+ chunk >>=3D (zone->nb_dev_shift + chunksect_bits);
+ disk_idx =3D sector & (zone->nb_dev - 1);
+ } else {
+ /* quotient is the chunk in real device*/
+ sector_div(chunk, zone->nb_dev << chunksect_bits);
+ disk_idx =3D sector_div(sector, zone->nb_dev);
+ }
+ *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk;
+ } else {
  sect_in_chunk =3D sector_div(sector, chunk_sects);
  chunk =3D *sector_offset;
  sector_div(chunk, chunk_sects * zone->nb_dev);
+ disk_idx =3D sector_div(sector, zone->nb_dev);
+ *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
  }
  /*
  *  position the bio over the real device
  *  real sector =3D chunk in device + starting of zone
  * + the position in the chunk
  */
- *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
- return conf->devlist[(zone - conf->strip_zone)*raid_disks
-     + sector_div(sector, zone->nb_dev)];
+ return conf->devlist[(zone - conf->strip_zone) * raid_disks +
+     disk_idx];
 }

@@ -616,7 +629,7 @@
  ? (sector & (chunk_sects-1))
  : sector_div(sector, chunk_sects));

- if (sectors < bio_sectors(bio)) {
+ if (unlikely(sectors < bio_sectors(bio))) {
  bio =3D bio_submit_split_bioset(bio, sectors,
       &mddev->bio_set);
  if (!bio)
diff --git a/drivers/md/raid0.h b/drivers/md/raid0.h
index 8cc761ca7423..70b73511fb14 100644
--- a/drivers/md/raid0.h
+++ b/drivers/md/raid0.h
@@ -7,6 +7,7 @@
  sector_t dev_start; /* Zone offset in real dev (in sectors) */
  int nb_dev; /* # of devices attached to the zone */
  int disk_shift; /* start disk for the original layout */
+ int nb_dev_shift; /* log2(nb_dev) if power of 2, else -1 */
 };

 /* Linux 3.14 (20d0189b101) made an unintended change to
--=20
2.55.0

base-commit: af5f12805e5cefa4fe68d6127c7e1fb78cd5535c

=D0=B2=D1=81, 29 =D0=BD=D0=BE=D1=8F=D0=B1. 2026=E2=80=AF=D0=B3. =D0=B2 05:5=
5, yu kuai <yukuai@fygo.io>:
>
> Hi,
>
> =E5=9C=A8 2026/11/22 1:25, Herman Semenoff =E5=86=99=E9=81=93:
> >  From 450ebc4be1d31f25855c6771e67d27718ab6540f Mon Sep 17 00:00:00 2001
> > From: Herman Semenoff <GermanAizek@yandex.ru>
> > Date: Sun, 8 Nov 2026 22:43:29 +0300
> > Subject: [PATCH v2] md/raid0: optimize stripe mapping with bitwise
> > shifts for power-of-2 devices
> >
> > In drivers/md/raid0.c, map_sector() performs two 64-bit integer divisio=
ns
> > (sector_div) on every submitted bio:
> >    1. sector_div(chunk, zone->nb_dev << chunksect_bits) to compute the =
chunk
> >       offset within the member device.
> >    2. sector_div(sector, zone->nb_dev) to select the target member disk=
.
> >
> > For ultra-low latency solid-state storage devices, such as Intel Optane
> > (3D XPoint NVMe SSDs) capable of sub-10us latencies and multi-million I=
OPS,
> > these un-pipelined 64-bit division instructions create unnecessary CPU
> > pipeline stalls and latency overhead in the I/O submission hot path.
> >
> > When the number of member devices in a strip zone is a power of two
> > (e.g., 2, 4, 8, 16 disks, which is the predominant configuration for
> > NVMe arrays), both divisions can be replaced with bitwise shifts and
> > masks:
> >    - chunk >>=3D (zone->nb_dev_shift + chunksect_bits)
> >    - disk_idx =3D sector & (zone->nb_dev - 1)
> >    - *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk
> >
> > Store nb_dev_shift (ilog2(zone->nb_dev)) in struct strip_zone during zo=
ne
> > initialization when is_power_of_2(zone->nb_dev) is true, or -1 otherwis=
e.
> > If nb_dev_shift is non-negative and chunk_sects is a power of two, fast
> > bitwise math is used with zero divisions. Arrays with non-power-of-2 di=
sk
> > counts fall back to the existing sector_div() path without any behavior
> > or compatibility change.
> >
> > In addition, annotate the bio split check in raid0_make_request() with
> > unlikely(), as standard MD devices already enforce chunk_sectors limits
> > via bio_split_to_limits() in md_submit_bio().
> >
> > Tested on an 8-disk Intel Optane Memory M10 (MEMPEK1J016GAD) RAID0 arra=
y:
> >    - Random 4K read QD1 latency:  avg lat 22.06 us -> 21.10 us (-4.4%)
> >    - Random 4K read QD1 IOPS:     42.6k IOPS       -> 44.6k IOPS (+4.7%=
)
> >    - Random 4K read QD32x8 IOPS:  1.11M IOPS       -> 1.72M IOPS (+54.5=
%)
> >    - Non-power-of-2 disk arrays:  unaffected, identical fallback path
> >
> > Signed-off-by: Herman Semenoff <GermanAizek@yandex.ru>
> > Signed-off-by: Herman Semenoff <GermanAizek@aizekgroup.ru>
> > ---
> >   drivers/md/raid0.c | 26 +++++++++++++++++++-------
> >   drivers/md/raid0.h |  1 +
> >   2 files changed, 20 insertions(+), 7 deletions(-)
>
> This patch is still unacceptable, the format problem is still the same as=
 v1.
>
> >
> > diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
> > index 35e103f0c2c3..aeb305077a5e 100644
> > --- a/drivers/md/raid0.c
> > +++ b/drivers/md/raid0.c
> > @@ -207,6 +207,8 @@ static int create_strip_zones(struct mddev *mddev,
> > struct r0conf **private_conf)
> >    }
> >    zone->nb_dev =3D cnt;
> >    zone->zone_end =3D smallest->sectors * cnt;
> > + zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
> > +     ilog2(zone->nb_dev) : -1;
> >
> >    curr_zone_end =3D zone->zone_end;
> >
> > @@ -246,6 +248,8 @@ static int create_strip_zones(struct mddev *mddev,
> > struct r0conf **private_conf)
> >    }
> >
> >    zone->nb_dev =3D c;
> > + zone->nb_dev_shift =3D is_power_of_2(zone->nb_dev) ?
> > +     ilog2(zone->nb_dev) : -1;
> >    sectors =3D (smallest->sectors - zone->dev_start) * c;
> >    pr_debug("md/raid0:%s: zone->nb_dev: %d, sectors: %llu\n",
> >    mdname(mddev),
> > @@ -330,6 +334,7 @@ static struct md_rdev *map_sector(struct mddev
> > *mddev, struct strip_zone *zone,
> >    struct r0conf *conf =3D mddev->private;
> >    int raid_disks =3D conf->strip_zone[0].nb_dev;
> >    unsigned int chunk_sects =3D mddev->chunk_sectors;
> > + unsigned int disk_idx;
> >
> >    if (is_power_of_2(chunk_sects)) {
> >    int chunksect_bits =3D ffz(~chunk_sects);
> > @@ -338,21 +343,28 @@ static struct md_rdev *map_sector(struct mddev
> > *mddev, struct strip_zone *zone,
> >    sector >>=3D chunksect_bits;
> >    /* chunk in zone */
> >    chunk =3D *sector_offset;
> > - /* quotient is the chunk in real device*/
> > - sector_div(chunk, zone->nb_dev << chunksect_bits);
> > - } else{
> > + if (zone->nb_dev_shift >=3D 0) {
> > + chunk >>=3D (zone->nb_dev_shift + chunksect_bits);
> > + disk_idx =3D sector & (zone->nb_dev - 1);
> > + } else {
> > + /* quotient is the chunk in real device*/
> > + sector_div(chunk, zone->nb_dev << chunksect_bits);
> > + disk_idx =3D sector_div(sector, zone->nb_dev);
> > + }
> > + *sector_offset =3D (chunk << chunksect_bits) + sect_in_chunk;
> > + } else {
> >    sect_in_chunk =3D sector_div(sector, chunk_sects);
> >    chunk =3D *sector_offset;
> >    sector_div(chunk, chunk_sects * zone->nb_dev);
> > + disk_idx =3D sector_div(sector, zone->nb_dev);
> > + *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
> >    }
> >    /*
> >    *  position the bio over the real device
> >    *  real sector =3D chunk in device + starting of zone
> >    * + the position in the chunk
> >    */
> > - *sector_offset =3D (chunk * chunk_sects) + sect_in_chunk;
> > - return conf->devlist[(zone - conf->strip_zone)*raid_disks
> > -     + sector_div(sector, zone->nb_dev)];
> > + return conf->devlist[(zone - conf->strip_zone) * raid_disks + disk_id=
x];
> >   }
> >
> >   static sector_t raid0_size(struct mddev *mddev, sector_t sectors, int
> > raid_disks)
> > @@ -616,7 +628,7 @@ static bool raid0_make_request(struct mddev
> > *mddev, struct bio *bio)
> >    ? (sector & (chunk_sects-1))
> >    : sector_div(sector, chunk_sects));
> >
> > - if (sectors < bio_sectors(bio)) {
> > + if (unlikely(sectors < bio_sectors(bio))) {
> >    bio =3D bio_submit_split_bioset(bio, sectors,
> >         &mddev->bio_set);
> >    if (!bio)
> > diff --git a/drivers/md/raid0.h b/drivers/md/raid0.h
> > index 8cc761ca7423..70b73511fb14 100644
> > --- a/drivers/md/raid0.h
> > +++ b/drivers/md/raid0.h
> > @@ -7,6 +7,7 @@ struct strip_zone {
> >    sector_t dev_start; /* Zone offset in real dev (in sectors) */
> >    int nb_dev; /* # of devices attached to the zone */
> >    int disk_shift; /* start disk for the original layout */
> > + int nb_dev_shift; /* log2(nb_dev) if power of 2, else -1 */
> >   };
> >
> >   /* Linux 3.14 (20d0189b101) made an unintended change to
>
> --
> Thanks,
> Kuai
