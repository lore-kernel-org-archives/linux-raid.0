Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086488;
	b=He4FqTKIof5JsbFjs7QTJB9CZAwF+uG/r9j2CuxwxE9nqZjxnh6vpvjS2KKt69Q84VsR
	 CHah0cBbAtJavnuxu+4Fqvr1mUUMOk680sBOOdHcvZRf061BRbPGJh0Sh2DaYpu1LssVy
	 tJyhlAj+cVynBBmV6EnyfCqxh53IZGiJv+gDPKANQFr6I94S/7Zbhh9PcRcgjqvKM+RFF
	 uQir1r+FfsErt0gKfhXSnpuX0qo7Ylu2cRrja80wTw+NFVlnwp6t/NXByn7RDlwtWFuzb
	 9eObHeLC44EBE/mLlp3DQLz6zQunuV93utZLa5p3e1yWVYhMRnkwUbtTjSL4iTRQxOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=tWEETV5aEHaLjFWUyC8nn52VBh8nKfbswPQHAPJBZf4=;
	b=zGz6Q9RkO3uJAOt3ZLCGlvbLJIbqiz8DeqgTbziwmrH2qXfMHyfd9drD3chhzETdKY5F
	 JUHN1MANFFtTq6F7t+v7SnD+sfW36RI/d5H4t4SwDPxNynR5eqkxollhkKxisHKyCkYm6
	 fkwQ3/AIFmaLW502ZCbiXjCD4fnEEXt415qNJMJKy+duIChyVoOoVOQ79/HBPuLaflFdW
	 cwrNWycRMkP+enfNM14are4lsUDCzRAc7CBKCIiypZBiznJB6VBMiKt3odYFXd6U/2hSc
	 gk0gOWn3/5yrZxgxNap++RSwRS98TJ7xZ4MvJzqRzkgNhBDG17zC8jk6fnXD84/bgkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7u2xzKd;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF97606A6A5
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 14:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF97606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r7u2xzKd
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2b4a99d4so18922531cf.1
        for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 06:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086487; x=1797691287; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tWEETV5aEHaLjFWUyC8nn52VBh8nKfbswPQHAPJBZf4=;
        b=r7u2xzKduGpekItyJGtpXSLOJlIbtXr0OCy6zwkkL9D0SvTScb5NO7AOcvwTuPIo0c
         cG3VYDd7/cSibC2Oabf9WFIL0cH/ZAMS6STuoZMvz6zXzYm+DjipTOV6oeAFIYsOPrbf
         ucn/DhV5oYUVRwxHSHT8loNfvOFNY3NWURGcM+R34yGqxC0pKv0u6hLx6Vt1fV0gXmuB
         bVMT4M43zDlMR9jdoU7FZKMEI/cXseJGB/OS36B1qbr/bBxuDRziEsccwE0KIKDFnJqU
         OK0lb4WsYZC/N2QH+2eHQshDLN1VRq+JeTqm5r34oMgENB9ZpdTih9/b3aYlvmo/Edzs
         j5jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086487; x=1797691287;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tWEETV5aEHaLjFWUyC8nn52VBh8nKfbswPQHAPJBZf4=;
        b=CsMOB2lqAZRUELGZkzBQYZjMBWVzfMEokCmwN0krUcKNhGmU53F9zoL35GgJvGU/tg
         QWT5LY1tgqrO+XAV6HF6VrYFAHjsARR2S+fqth2ki4uRwR6Ms5VSMKJsGXXNXE8sHwyD
         fuxm5hHjfPrbwxFqEFmHCxV+y4E7W92iaBrfgt8xj6+7E2sA4JHPjopXFIt82L0LE7NM
         WRYeznCE8T6mKsNpIophcA+u2tDO+4iRxVkLVjmoyxlUf6XVm/W9WBk3HyVL41p6gpr8
         prfD7Gh07P+6Ak0UEj5Y3ZlCwB8F3QHRGBot0m+xB6zYcyuSZMqTCcNjvU+IHPtvNH3w
         S9xA==
X-Gm-Message-State: APuU4Z/D+PDL+G12osrH6I7bEno7SOYZOKBmYCi30lCkpaeqlvoWmLsk
	teccYYAph2vGQEuuTJEOPpa8QyTi/gQD2tA+7DPVv+iG3xEhSjwhA3f2
X-Gm-Gg: AZFdTZe/wO/4ZDHoiUnv/7z3ZNFmqfqHxQi0XdAr2sk8PKzrhXmdyA0xPWSHhLGVz7c
	0stDiufMW82uk7E40yTrkF9u6ofJxFOeSq1MBLXSTYoEpI51bO8Xfgd0OQUN9m/NBOz9gmmtl5v
	SBWGVGu7XtY+Cd0bYFbej1SgWfBviYW6/hVnJ7mXoffLRbzuimHP2SIRxmg7k6Jm5frPoau0xri
	Ip92pBgW5g0Wo9uesooMU7+9Cccmy/KJoxevRb+TtEpUenBEL10gnbVqxzIBg9E0DB6BELsnfuD
	ZGh8Xp8OHlmXbwEL/G4CLsRmKQjThNXYtq5W0JXReemy7CbAY836Ht9GOLnlUiaz67TPIDtMhlT
	suoYHqb2+5BXYJUc5QMlrMyPwEcwg1iWwR0XKsvQv0vg/VdWzJqrqo+WMgxYFhPBCwDHvs190kV
	AAbysmay3JnJ86SaNZi5paDVGP/NLxny+2T35VHmHSEFXeeeFp4zMUIdhdT8Tjj/svnFbGVcPaP
	h5xujeAXzHbZD4WHjGz7K7/ow7mG3kHbZuLfE06mEs7eZajyNuUGdDsVlBKzKtLyrw95s72Qq1/
	6BThjCWewl3gLTK6w7wtMq9Tl6/tDqUdv+VERfOwX9L44e5Npz9/OTpnjPgTpRp4XjyK2cqnTx4
	WjbkdLQp+uJr5pzWRLdnV9L7f/lamjwZJrBn6YZF570wstxe46c1aSYAAL3zappI+sXbrHmXsqt
	9wTbq4Vndi83IOtJBSpp7NzWY+BbHSeVG/5O2NQbVo7gx6rM/Stu/dHvRT8gZSH9LstZYA
X-Received: by 2002:ac8:5a0f:0:b0:55e:b02a:12bf with SMTP id d75a77b69052e-55eb02a1703mr1187131cf.38.1797086487292;
        Sat, 12 Dec 2026 06:41:27 -0800 (PST)
Received: from ip-10-0-128-197.ec2.internal (ec2-3-41-210-68.compute-1.amazonaws.com. [3.41.210.68])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm46798196d6.32.2026.12.12.06.41.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:41:26 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 6.12.y 1/2] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sat, 12 Dec 2026 14:41:26 +0000
Message-ID: <179708648637.2467.4150650843467668637@gmail.com>
To: stable@vger.kernel.org
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>,
 Yu Kuai <yukuai3@huawei.com>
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

Backport of upstream commit 078d1d8e688d75419abfedcae47eab8e42b991bb.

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

