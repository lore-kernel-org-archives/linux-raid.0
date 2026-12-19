Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651198;
	b=cTtv4Sfq5D7LBf5Bo162eDFNhMltI49d1fdTxuo1B6v1we9/tN4/HtJF87wyhx60+ASz
	 7GnzhXrasW1X5UKup+/KgL/BO750i5P47UEEwmDMMowuyRUtJeNgVeUMOYMmgqYR/KL66
	 W+n5o3jq2gT4O6jUI9tFJsbx++0GQ3Gg6/VKgX0tyvcYWKv1KrcFSk4BICKPh4oy6OTFp
	 yxJB3sq6OPUyah7tnz2ZZiciZMmaFEoFRxEPlzHJmwUlfx4Dr2S1dQLEz2v1hG/OCCUHc
	 pYbt9xbPshbtjdcwLjOMsGun65wSOgQaq/T/R/lT/gHZDj8gB1kgilIGK4jkx7T0ysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7Bc8b4xtoY0qcHsstiAZ0yDdPIXRsqnjHAmMRuqpdf8=;
	b=WRTxer3LEQgRUJcZJS9IiidgeP1T7msoZ3qJfSQroWhgYNhaCHWOCtvhv+GVhWlrny2f
	 AIufY8Ih3E36PL313S8JL0X7rpJ1eZmOJ499rpMdow+mnL5NJOe44oZD8YCt+bdHkaFST
	 YjWdusfUAEvbDiGWmihe6pw0LZiPdf2nL9naTGB7N+QexP5JE9Walx74NkP2qD/i57o9+
	 rbNZgMxs9pSPI2BGFtaTufbfEij8AxtN3Xtfip2MsMaEC8v6BZ44lzRfUYKQPGPwv6WpN
	 58mCYfm1k1iuNXcO4gEYib27TkMQAkyCWM0FZ8vtz9aEEZL8QyGPcn/L35nYyKZg+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhFyWTmI;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE824606A332
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 03:33:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE824606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OhFyWTmI
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-4af81963f35so1289874b6e.0
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 19:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651196; x=1798255996; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7Bc8b4xtoY0qcHsstiAZ0yDdPIXRsqnjHAmMRuqpdf8=;
        b=OhFyWTmIULGV1HJcVrrsdNIlxvNGNRtN1gZONmu0/ZN4AZzq+ahqWop95H+DydxC0k
         zhRhghqrH8xf4INvgJwDqL3HkSKJr1562RH+1DU3Ei9a34cX83awBPPLO2HwEOW779aG
         wrFt0zZAKNGeiPaEg6tgJvow8Cw17Bbg0OAQpVzc2mhQ5Lpf2FgV87j8a2llnd6td+JF
         WyGI5gsMIpQ1ulsLAzghlf6RA+v0TCbdlPduZktmv/WyTJwyXk2O2pXM78p9HGmqhQ7f
         RWciMRBeWPDo7MxTKcS4Bpz7TjhipNecw6uy8tHUjx7b4uVko8gM6zbAISjmVbUu3hZi
         scAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651196; x=1798255996;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Bc8b4xtoY0qcHsstiAZ0yDdPIXRsqnjHAmMRuqpdf8=;
        b=gG4M09MEJd5SiOmBe4q826Ob0QeWmZplfvPCshn97goQFEfX2vrFq4CmEnQ/W6SaRD
         H5vh82IjWuJ0pfm4AvetKkcNSa21c3OjKJ9SYVYmDi4YjUq/aCmWAZOA9WR2kEvJmvVV
         DTpJGkXoNdFuqSAEkHy4mPYtQ2f2avXQQlrfUOnzL9SQeu9Cm3xsdnNqr0UBk8O7nM06
         OdK9CT1GhHz9CeeCCYKSMGd7+KDrDbJh2FHlymb2WB0K+UM5iAZbQnEJUe2qtyClVGl5
         i4gJiC1Dj75FwAokK1aSgONb2QdOV1rzdNEfiyBK4EOrS24i5s6K8J0e5P7VsrA6Gub4
         jHZA==
X-Gm-Message-State: AB4q+uFNGWBcK450y8NEuxBRk8LX11h0o7EtidbO3jjnh2m7b+dceFsN
	5BIbvCZPPfh+L1kbId7PnguxHbdp4iIEWX4a3netdSsBmM9dZnwTC213
X-Gm-Gg: AZFdTZd40/20buOOFOTYHHy8UmsT5B0csOkIP7YXIzDikj4iCqHqXG+g+YOJfsTPmvK
	hFEoaVo3iQLxfRuIB+1aeF2q7opw0hL8OJuZvD/iteJg+3ObA3yvDXERR71SJGzZ7MNzBsJVbyn
	j6MyOoDTq/e0W3GHuh8W1jC9wtEE5S4PWljqmH7tRnJaKsThOPFN01duR6N1UxETKbxd2RE7z7A
	HE3DiFgnS+Z5eFO7o5SNONhoT/X4c9iHgVM7FqUDxMPBvXh8+VeRuXRnlwpB1OP607Q0g0aKGDH
	dzGc4RXWoiB3qDqJztN3GziRGuAMRuv5Ht3pxCYPz1ZqMk+L2nCmaUQZmlsiHTCdkduWLCKKNrU
	a0utLFju88sCXC6KxmEmgJl3OUctgrAP8o9mkJjV1zMEgfcLxNlgTFJPPeT4c/DbMMns9IxapE6
	ta6NilEAAYgCSGAyRQQV4fnFA7xN+I9ZEwdVeQGt2B2kHTK82NtWe1Fq0ZgFpArJ+t9JF/X+KFn
	EtfEmSTAFn8VbhTAAa2AE2c8lwjs92E/ALrb3NtKcn/ccBCq15vKgaU6EzibfB6yc5YpD4qTXKB
	VvKxcEqWqgLOsL9wSAsENUnXTiRPG2CcboK86ezlf6WrppAmH+IeQ7rkWUKov9+X4TU8i7v+yf2
	2yt41aNaaemciFwLktHrUWRmlNORG7z8W7gdOOsEzPtjqoQzTX9QYGWq6obl1LGHF0OdrQwOkJk
	0RJyPDHtuKRcKe0xikmiD6EyVZP7WPoyg2+pVSWhI8s7BMKTxw16J2C7lG7/MbC/QwJtCoyuCFN
	wc/uFlNDtVAklggVYKjT27TbnM=
X-Received: by 2002:a05:6808:c3ec:b0:4f8:716d:793e with SMTP id 5614622812f47-58542f1ddd4mr538270b6e.46.1797651196661;
        Fri, 18 Dec 2026 19:33:16 -0800 (PST)
Received: from runnervmee2he.4igad1vrg20uvig0k01iekocle.gx.internal.cloudapp.net ([20.118.39.253])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669e8674sm329389b6e.13.2026.12.18.19.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:33:16 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v3 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sat, 19 Dec 2026 03:33:15 +0000
Message-ID: <20261219-raid0-v3-3@ylh440104.gmail.com>
In-Reply-To: <20261219-raid0-cover-v3@ylh440104.gmail.com>
References: <20261219-raid0-cover-v3@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>,
 Markus Elfring <Markus.Elfring@web.de>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: Gregory Price <gourry@gourry.net>

commit 078d1d8e688d75419abfedcae47eab8e42b991bb upstream.

syzbot reported a WARNING at mm/page_alloc.c:__alloc_frozen_pages_noprof()
triggered by create_strip_zones() in the RAID0 driver.

When raid_disks is large, the allocation size exceeds MAX_PAGE_ORDER (4MB
on x86), causing WARN_ON_ONCE_GFP(order > MAX_PAGE_ORDER).

Convert the strip_zone and devlist allocations from kzalloc/kzalloc_objs to
kvzalloc/kvzalloc_objs, which first attempts a contiguous allocation with
__GFP_NOWARN and then falls back to vmalloc for large sizes. Convert the
corresponding kfree calls to kvfree.

Both arrays are pure metadata lookup tables (arrays of pointers and zone
descriptors) accessed only via indexing, so they do not require physically
contiguous memory.

Reported-by: syzbot+924649752adf0d3ac9dd@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69adaba8.a00a0220.b130.0005.GAE@google.co=
m/
Signed-off-by: Gregory Price <gourry@gourry.net>
Reviewed-by: Yu Kuai <yukuai@fnnas.com>
Reviewed-by: Li Nan <linan122@huawei.com>
Link: https://lore.kernel.org/linux-raid/20260308234202.3118119-1-gourry@gour=
ry.net/
Signed-off-by: Yu Kuai <yukuai@fnnas.com>
---
 drivers/md/raid0.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index efff5c4..cdfc7e8 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -139,12 +139,12 @@ static int create_strip_zones(struct mddev *mddev, stru=
ct r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
-	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
+	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
 	if (!conf->strip_zone)
 		goto abort;
-	conf->devlist =3D kzalloc(array3_size(sizeof(struct md_rdev *),
+	conf->devlist =3D kvzalloc(array3_size(sizeof(struct md_rdev *),
 					    conf->nr_strip_zones,
 					    mddev->raid_disks),
 				GFP_KERNEL);
@@ -289,8 +289,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
 r0conf **private_conf)
=20
 	return 0;
 abort:
-	kfree(conf->strip_zone);
-	kfree(conf->devlist);
+	kvfree(conf->strip_zone);
+	kvfree(conf->devlist);
 	kfree(conf);
 	*private_conf =3D ERR_PTR(err);
 	return err;
@@ -371,8 +371,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
 {
 	struct r0conf *conf =3D priv;
=20
-	kfree(conf->strip_zone);
-	kfree(conf->devlist);
+	kvfree(conf->strip_zone);
+	kvfree(conf->devlist);
 	kfree(conf);
 }
=20
--=20
2.43.0

