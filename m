Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207315;
	b=So+5mXgZm4W2mLR228p4c2419afhvPWEhQUJpVdAwSDbuWozx+DeSIsoyT87kuknNx7S
	 FCdIfH5exl5+4lLuav4zWlvYrIcyw7r8S1T7mfXZDptr7ryvdtMXO5vbkFlyuny6bMhGI
	 NvyPBrpL5cK5lOa/BItdbT7ZicF3ApAn3qw6HifkntRdnY25RxM48SoTFK1BVPRXSWbHx
	 oxKuNnxLjNycVTdjk4RUTeibzhMia7K3HAzKqNrzMTEyqA7WmioQ2KxjGQJNW0Qor1YYN
	 i8DDsPA43BmSCk5jv2IFVNQJurAbeUodejkvefg6Q6Y5EHNsnFXwqurquK3kNh/dzdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MyoG2owKd8J2MEKq4c4k8fdKiMx0Imhw9E2R3Dlk0k0=;
	b=Rt9IizAcITaUDO0fN0vA48X/pkN6LGd8IfZM3MM/0F2h5rSCf1KsAUGLSepcrfmnF3SS
	 BJ1K4LLl1ciibMhbI8m6Yq4jZ2W03piN90hwbtdts6anWgW5USMDDq3g5ANOoq7MIP+Th
	 0b6eNtTR6jtoKNtITDdWM4azw9BV4QLFuclAoqTFt1vqOloxCZCVYePxOVlGSiqz9VekJ
	 x61s6EkVdb1U8qQgFFbAg0U6FVHloYxWlXbXspAzlMh4E4KpGFOsKcjiIzsrXdWYkW8mZ
	 J9Y5Fqq4+EZCpFdpu3gxfuVlO/AWPd6w+sVSa0saqoSyclKHL/Dzdzob0FdgBqbVWOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3+tqQL;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2418606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 00:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2418606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AV3+tqQL
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e468d51b1so897929b6e.3
        for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 16:15:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207314; x=1797812114; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MyoG2owKd8J2MEKq4c4k8fdKiMx0Imhw9E2R3Dlk0k0=;
        b=AV3+tqQLRi9oD0eOSli9wzZmfYorOi6A2Z8p/jaX7dkkqdWuOVN3xBn7Px0eC/dslp
         83/51SENZRXQeVnprqbFBPwAZKqMMdCMNuNdGDhILeOXhWvGEd31HQwoKY1om6y6O0Gr
         O/qZ+w84g0Tc90kgn+W2BpdfsTMt7Ce9bkI+BmrPiLTgMwhtjY/aC5kIBw/eCxKoKjiU
         yoKsCIjCguF0PhzR7qJUVGcqvK4hIGl/TNp2qf8FfsebZGeGVXT+GnqYQResfL6k6Fax
         fgYAn8AaAlrU30tmHwDyJNbSWnbdvSbBgnpgPf6ItJyujLeve5xxl+mtTF9296XV4Mw/
         iIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207314; x=1797812114;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MyoG2owKd8J2MEKq4c4k8fdKiMx0Imhw9E2R3Dlk0k0=;
        b=d8qhPLvIlwAnjQvCOJHQj6hy3LMUWhyPXUlC2lJLBv5Bby4Q8QYaQKRrPDBzXdBnTm
         tl2xfyWkcxMBSnduiuG2UNTd4wejazYMJo7O6Nqfyghdyf0//jajNzbS5jeBbu1iEtz6
         txf7D/9XkremKtredUtvxFLBa9kw6lbEl7OwhXNipCnWlFXqP6XsHQNM1DzNExhMzxMD
         l1fzRLXBo9/KFYCjQc3RijAgOie2Hz3GwUVzxAIfB5AC/J9nSBf4QjknEKbOTgrXqN40
         /mu1ADRt9MMmn6tOXiiFuhXtGpn4Fo7q9oRo4quPpDe3wWCzcAlPJQRakt+TtUbrxA9R
         mg8w==
X-Gm-Message-State: APuU4Z8oTq6zxrzuwT2GYzm6sCYrLOVLe7n0rSgiEWI7bybBiLNH75TL
	j8dnAzzPpH7ss06LM8pjpRlkUZLTFlL6oGM3iO0PJz9ZFuDkbyI72bo8
X-Gm-Gg: AZFdTZcOt1V4MI67jZW9lYFAUQKOfuVqtr00zm5bh649eJ92cEV54HoJQVr81AkujL+
	riddpWNoL9+6Ti+bafE6p9fuYQ3VbHYXAxx55vPhEEnYW2Z7TwvWmQ5UdH1dqFnw2ptzj3AAQOn
	HSZNVl97qpMLcTF8I3e3VKx0dklCXTLSacE7iUTzBE45d7XaGE6QRTqLlFG3SF9GiHfinZlRbIB
	mGImGbEryOKM/AvpY2YlOHbZYLYeoCCF5h2D058TTaSfM1l16kQaggS6c/x8Y1736nSZ6Xf+KEm
	Y8yqo68EPtYcb3YPBiwdwQqqeGgBPvh4jn2ofyH+Jpb28qoNsms6NnOXJQDsIgkJGGkV4YZy7r7
	6QI+oLveVxyPV/a7Vh5vvSv9rOEUaS2IevnoFjrCE+fZMGUquq92ZXwnLTFkubS6oA0L/NstFcP
	lEycq0j2mewiyT0fpYiaymziacZ1JKTj5Ses5MPlBbJwn/jip4GhTWZFmvfZKGow1RDXPnPR6Jg
	NlRNlRYSYt+O5s/E/nkch/n9kfJJ5pBMmXMJuW7wruKEw3VzG21blq2HIrregb2ZGzd33DAqx/q
	z+1OCImciEM3y3FuHHxHiRlOgsMMfHoFnlt87ubO5DWRpKtq93/Wyk/3bDS4b3e3PmHou+CV1AR
	eeboAYdO5RhYor4NZin/FqiW+SaHD1c5S1JokwhE0yp5R1KBuKS78u0JXw7lcuPt8qM1ESlh+uu
	nsuxf4JBdQJtLLzhwWTWIqUWVy6ZRkXTPm4wE+mn2hKYss8Pf9SVHSkvuwCX2mBsm57XxrTg/Yy
	KegSQ9B
X-Received: by 2002:a05:6808:1c05:b0:574:9463:5511 with SMTP id 5614622812f47-57fedc7ee73mr6141477b6e.48.1797207313660;
        Sun, 13 Dec 2026 16:15:13 -0800 (PST)
Received: from runnervm5g69j.efu4aw0lgpzubixmkaspn5g23f.jx.internal.cloudapp.net ([172.206.180.167])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe6e2ff26sm4910786b6e.1.2026.12.13.16.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:15:12 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and devlist
 allocations
Date: Mon, 14 Dec 2026 00:15:11 +0000
Message-ID: <20261213-raid0-3@ylh440104.gmail.com>
In-Reply-To: <20261213-raid0-cover-0@ylh440104.gmail.com>
References: <20261213-raid0-cover-0@ylh440104.gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>, Sasha Levin <sashal@kernel.org>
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

syzbot reported a warning at __alloc_frozen_pages_noprof() triggered by
create_strip_zones() in the RAID0 driver.  When raid_disks is large, the
allocation size exceeds MAX_PAGE_ORDER.  Convert the strip_zone and
devlist allocations to kvzalloc-family helpers and convert the
corresponding frees to kvfree.  These metadata arrays do not require
physically contiguous memory.

Reported-by: syzbot+924649752adf0d3ac9dd@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69adaba8.a00a0220.b130.0005.GAE@google.co=
m/
Signed-off-by: Gregory Price <gourry@gourry.net>
Reviewed-by: Yu Kuai <yukuai@fnnas.com>
Reviewed-by: Li Nan <linan122@huawei.com>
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

