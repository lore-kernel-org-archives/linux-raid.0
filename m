Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757489;
	b=mGiI0Uur7bVdMGhMTJfkJfm89SoawIquHyt/tcdkIbC4y5W8TFiT8D98DOB+xTKhnd4k
	 sgIs3fOilAZqrg+3fCXRbzUMUVMq829METTb6/FnA5efbqhtpmddNXSzygpxEgVlpyl8L
	 cUDt3aGwgitWZq8n25kNzea7ws6QTENemNYOdOJE15x70lTg13KaDJPtfTrESsgiI3DYw
	 B2d2N9mXhGHFCtul/s8vD/nRpGZARYIw8jdJuM2Bo73xEG3sSyHnjY369wQTTOAGDJ2Yp
	 hj4EN1Wc2EETdB/o3tZZKgAbKTHcrZRLgoSyX4P0qpy+IZnW+wRN7gASvS1nsJ2S1Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Sro1KWx4Z6FCBWP5xIlmqSVwLHnuGK2Sv1UwNhBs+8A=;
	b=kjnNLZRkiLWUtbwDcNdvFM3a7IB2D+UTVqnmJ7yjJWnkX7sJA1A+5YQc9S9/LrCnVJMv
	 DkSNjtsbsyr/0wrJ+qZdAM8zC+wmRHf9YgLyzC/JrQlH/qNmiMT11MVs1PJyT+Pwe86qH
	 omCtReNtXda6FqXc5zDMtFYT7xvzHOQASBE5vnWcEuvgZ8TlvVLrX8ztRz5XdHjpe+EeC
	 V7n3tR7dnvgNLKgNSnYNBrIhv6Ix1xqS4VQkj3ru6+PdxDERQYBFhGTSjgptCKeDwP7R1
	 oGIcpood5EXBsb+4omY59+Xxljr5E3yhPWqTAfLo2dZtzHnLjVw809zxzoD9i0F3rSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvIjZ8NA;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54AC7606A32F
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 09:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54AC7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FvIjZ8NA
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5675d6bc8so20345855ad.1
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 01:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757489; x=1798362289; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sro1KWx4Z6FCBWP5xIlmqSVwLHnuGK2Sv1UwNhBs+8A=;
        b=FvIjZ8NA/T6ZYzG1yCaVmfYeTMglRWQ1z1f78Pr0a4wMDxzkPjfFSQbgi7Yjheug6y
         tTuSptrenkcv9FpDVWoSnxhfF9MBvWQCiRKJRudseu5ztHE1W2aRzwaKjbq7JkLs8wW7
         8R9wHaHLmeX5U201AV8ZsgANTb83jvrHnvvG01iBhx0OekjmawLRCAGGemRvQbTUaJf+
         s+pgI2l2ocrJg/+oDSn2dXoksC1NUaaoEXlG0YEVAZ2CMlK6bEj3bAWnn5SSLPbGd6Zh
         W6bq5fvZCKqWZmspwOMNcns9/zuDAcfde/6qbKoFVhZ9RqndmDMGbtDBHNMurP443P4V
         SphQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757489; x=1798362289;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sro1KWx4Z6FCBWP5xIlmqSVwLHnuGK2Sv1UwNhBs+8A=;
        b=wvcMxnbVzmoLc8LCgfmMn/QitqXX5CIMJ7JtKoXTH8erpqAECXULTuepTt4iEFyTBF
         ECRMVI5XhEqXQOjuL2W2rmYJNoTYppehPhec4+AcKsh0+uR1RFRmKCBcvfW6cZLrN0kc
         hKD7mlTt+yPDHPdQ+P9ZXlkh79it2y+tC8bawK9JKrGmDptamNmpZGUwDhYm4vA1Quz3
         5ceL2kygXBVOYdb9u2qom0oGcAA922PgqHnvN+qheKHi7h2r0ta4eMpzAqnvlfg+xEtC
         kzSTa3MWV+kdEodWb4lAQsxYlFx6+fOz6bKKHReC5Cc1n0QgWyb0CLVKw93hHTlW6FSm
         i8kw==
X-Gm-Message-State: AB4q+uGJxfu1XGqUo9djbAPM8OtUEa6zD1pmyvU9l8mSvflryTeUl4+2
	DAe3FPpJ03XJU56PR917UNFkczwLVTB6XFDL8ruDmm/7D8xFDni1fXmj
X-Gm-Gg: AZFdTZewurgvzfoxgKxK/F9wGmkdy3ektiiSK8tPDvfzvo01YNnXsrPoDmaQF7toNKf
	hk3wn8Cm3ayTiYbcl8TvEivPJ8YiZqLjgKZvcRJ5zGe28cElWfgreeZ5acp42b9l+LU/90avkiy
	4qSrcDXqlAJ7fUbJDL7NQG59ylluRbDMul43S3aK9YLxNjlD84JK7PcV0ioa07G40gOHtGNJTXk
	lWhOCWuYX47nOrTRvRhWmD+CKmJKjGfD8KCV/5t+4s7631Q7C/HUk1cTLOfZKZ4rAN++/SOux0z
	2tBdBMgVuruXFre70O5uywhH1mrp11GZWg+k76CQ1R1Of2oTE6LiU9onnQFes+1RNGHf38Xv8SQ
	EgkMNDyUPXJTdGtkMccM6XtGp0HrcJEF5CUmvMCxbhRmLhSMTMOsdo+36kqsnWe/ePRaTSj/5rE
	KzlDdnX7cv+OlJh80ujLDM1z5wh/7vKyqPdDxGLKB28iXH9hoGTi14knA5neEcVw9JDMd8PDTPx
	vFA4lBEnoc7TUw/2gSiP3QhaJa5gPL9RlcgQdqgF2T+Isdy419z3LVwESyA8FEzZ1o99fgIw0+x
	W0g3NN0RbiiTvyabrzqyGdSSj92mLOGHl91bv8qSqFgJMoLYBhGFjLYsu723ZrKfzxgxHL5CSNm
	vb2b9/pijmd4EfJKYbPc3AEneoI5jbBAe5NCXiADKXUcyAtasjK5mVpSAMhm2X/kDe3e3dpOnkf
	m3lFiR+DH68aeJFtmwQ15SzMNJJtUMi14T3rJeemvCmSwlbigYikg8EWZSZm4rgUgHMineGYVcV
	XKdDP28+abCBjvAQDmsc2ne2/aim6RFC6wCytYFRzNuPiw=
X-Received: by 2002:a17:902:e801:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f590dc2723mr31403725ad.43.1797757488487;
        Sun, 20 Dec 2026 01:04:48 -0800 (PST)
Received: from ip-10-0-134-50.us-west-2.compute.internal (ec2-3-42-157-170.us-west-2.compute.amazonaws.com. [3.42.157.170])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f72a544826sm742535ad.29.2026.12.20.01.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:48 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v4 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sun, 20 Dec 2026 09:04:47 +0000
Message-ID: <20261220-raid0-v4-1@ylh440104.gmail.com>
In-Reply-To: <20261220-raid0-cover-v4@ylh440104.gmail.com>
References: <20261220-raid0-cover-v4@ylh440104.gmail.com>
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
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index e443e47..343ab69 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -137,12 +137,12 @@ static int create_strip_zones(struct mddev *mddev, stru=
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
@@ -287,8 +287,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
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
@@ -369,8 +369,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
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

