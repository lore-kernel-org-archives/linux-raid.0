Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757497;
	b=U///mlZZXo9bhbihRo0+iEzr/wDn5XDwROvyFWXQc4MYfL1Ys/wotzokpeTHN9kCo3Wt
	 UQfOYUUQpGmtlLytNfb6gKnat6/gPSwrJkNRAtnBOy3Vk9rVmOOqrJ8q75rGIjNmdffGE
	 azpl76XI3sikRAIOw8Ml+ofs7eOmWO1eI6PHp5jhNylHSW9MDCdXdCKwhRCq38VKA1+W6
	 3QzGv1VC21/J4CMaoNcNfRVL4C60zqx+55uwfqyw9biY6PDaiDhmYoogQVRFYaCpAbGZs
	 M7ZrthYqlyNRdcNBLQD63wUj+/y8pLDjweDfTrFKlEHa6Go7UCaISMGP0/XZiBVXQhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5KZQJ0BVpjlWiW/Nma5/D5u9fRe1RCWkIh1CecLfI5w=;
	b=u4JYi6C/+zX9vukn3pL18hAd/odznuQuybfXsP46yTcLZ1pP1iyNL4CrY7cwINSFgwgV
	 VIFn6s/a9zQmbHeEaclVYmXms2ZqmAwli4kERDqwG8lJuWhRb7+wCZeHfYT0MDC0nfOLc
	 5l3rv15LMNJqKctF6PP/dxlMGlpDwFXGR93vVfPnzTkMnOm0dSEjNJLpRN/DWiJe4Gpmi
	 E0/CHlKMe0IsFYFAkvL5eFesIFLlf1Jx58m163LHbRYSHgumYqBiFDymfg027VmrT/6cv
	 AqpEpjL0Tfyq/KHTpvzEnQ4KdzYQehCVa1eB0a4L1ImcD/KLUJJO6qdpJIoI6IJ7Wng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6JaoP82;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54F4A606A332
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 09:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54F4A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z6JaoP82
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2f59de176so2364804b3a.2
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 01:04:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757497; x=1798362297; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5KZQJ0BVpjlWiW/Nma5/D5u9fRe1RCWkIh1CecLfI5w=;
        b=Z6JaoP823DhNX3LRJy2Vb9/W5Eb84rgBRUfS5iWwz5/F40dJd/jN73DQimXl881NEN
         m8YZPKjxUqngM8rNmvH20RjyVd7Ya1GSJn9BWcrL6H3P7ARMnaEZUYR/4xD15lPtZNHF
         LhjDUnF//Fe+4/aKoTnM5JrdNxMTYQX/8JOq+5wV+8oSzhVTCVL0JFeJS5E8y4VolfCO
         Q/x8pWjvZ9LxFAr1+7DLofzqEyItZJgWoRKW/eH7dqaQcEL23jfKewOd4SXAWDKqZOfF
         w4VEohtYryyQXEmnTFtF0YYmtm2aPk2YNMWKg1eEZUfB6kOd1yj17aMNO6M8+pUFPTIL
         apTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757497; x=1798362297;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KZQJ0BVpjlWiW/Nma5/D5u9fRe1RCWkIh1CecLfI5w=;
        b=qEd/vbTkQthSLep+xRFe4uoJSlLEqnBla/Vm6ooxYoXynEKgLjIUlTXwEOk8j9KVXM
         HEGImr2Z+u62/Y57wn8LDI5R69CS82EExZLo2/HaMvi9tJm3BtDIfsSb3WfqPgZvS6jV
         3Yru/Swi9ZfBIbu4x8Mi9+Yj+iLK+WbMLq00DRI9PKD2A2OTRKQWGrCxEniC+KME3W/6
         PPRZdFivFwtvhwDTCAC8rzPyv0yu72l6Y3CpZ8T/vuADMAB4KvjK+TQSSPj7eBL6EhGS
         B6FrL6tdtYseqAie4dSaU35uNsGQcvzdfP9DZa+DSCIGVIgM0oHNReGEzgznNZt6rcXu
         X78Q==
X-Gm-Message-State: AB4q+uEk0IGZ3hh/7yRWZMLqEQThuywbLK2hprNmRal8j2uwa+uy08xG
	7K58rLJnp7qUJVLF9cPhBpQdnjQqbfzBH6pbL33VMd9aCduiT2qrqXWz
X-Gm-Gg: AZFdTZfAq4DWOlRLOxJWbFZEjpqLNvZfIKfYzokdA/kHaPf+x+PJ0/Cmv5x25wnRUXC
	Cl4+cJn0Vph9+YuzJDlOjQ1RMbOXxMtDZFOKp+t1blIzPX2dkZt9luo7s6pyArPaUxnrGm8iTUk
	i/JAKk7Zhr6OJA7L3iL6ykoI27CWLYdm1bgtKE/LBtz0z+CQ6ln/WPCpZVluPms+KGMoLSuIMs2
	6HJHKkhHOEHac32f5gGWgbaky+eAxBk1EUaF4wvy5A6SfeQHoh+F/bMwLSxaQXpi+hE9TFl6JQ9
	vtQ3V4xfpVIcIVzq7J5FTOLQT+xdcyMERhSEe9frEnWCpySRB0IHi6GML1jB9mkogZJS6O+f2e4
	A4mztLC9dHgJZLcEXhj0NCKuFfyxFzf5Ndk/XSEaSwcnp8adWmev/iY+dg+lB/K93wN5/kHVkMh
	dIcIJPC7AdxNp2o2xQRDBki+C5TlhtPga2Gg0NpP4RuB+PmhyWSBKak/raa3QDKuUAYEFs+tzCh
	Y2XlM+EdaXhDtGnb/1rKETmVSqGdflhSYU45iK681VK21tmvJskDkNlqGP8mJdHnthfsme1nrt8
	eJHyZYBP7MJl1rbDNyGDECT06qnP5sQedFnZpjbg+mXTrjOqutA3Df6a0YwAVfMTnrIXMYuJp/w
	Fc4drFdSoW2tkcGYi76zT8G8Nh9Uu2jLRE9rU/mm+2XH2BQZDKP7LRg8uWUmnOHdKA81arLPVHi
	gJXNLFHoJvjAoO8iaH8KV7b2Npc32p1Bu2ZjgQ/IkfDwqgVCo99BCE3E43+hTT7ZfzxT/0v6ywO
	FT5sHg09iaZG3WLDMmDdvUwuLrmTc3kMe4uw0+UP5ozo0Gu
X-Received: by 2002:a05:6a00:430b:b0:8f2:37e6:29cf with SMTP id d2e1a72fcca58-8f24612e00bmr3116879b3a.49.1797757496596;
        Sun, 20 Dec 2026 01:04:56 -0800 (PST)
Received: from ip-10-0-136-149.us-west-2.compute.internal (ec2-3-42-157-139.us-west-2.compute.amazonaws.com. [3.42.157.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm2770407b3a.13.2026.12.20.01.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:56 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v4 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sun, 20 Dec 2026 09:04:55 +0000
Message-ID: <20261220-raid0-v4-3@ylh440104.gmail.com>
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

