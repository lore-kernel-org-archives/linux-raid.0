Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207255;
	b=oUEflCmsLD/JnN3BBKik6lIXzf9BG/BMIo90vW16SS0mfq7zTS1qtHwr57bCYBJ2cjTG
	 1F+8ZxNQcEqDBkiJVnlbwXSwSk76LhYo1rHpDvMzgHKhTdliYYq55eZn3pAdxhL1s4ELQ
	 i1o4bKKVlzu9KtpVT1Vd+6lt3iKnYAckEUgKM959fOHNpGzBNM+iPC9xpcCefBIujpBje
	 jkw1rbCaQNitCltCx0OUUeZzHyGIu5HAOvlI4JCnufuPQiNrmSNew9aHE5CI8tITAOfuJ
	 k87x4E+b0fyF8VWLNTaIU29j2p1dQ4/LGryoCBtxPRkDdWFuIlbjeg2M3Qc14SzphYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
	b=nqfOpQ/P+NWNqnafwhm/WHTMET5pzoKSWrJafDN1D1s+xm+/XWlglh+gHrKdtBfFnDDc
	 R9ePcUf6vpjHJVXEV0sufNLBq98bjjm+Fvh0RictnNvcZwmEVafb42syKY08LCw9VHLGA
	 TEIur44uXAM5qgHDjYLTJvKmVWODf4kXKSnK0xFYUyZKp/8tBvyKwp/Jd7p5aZ/jLYo1k
	 1vGNfxVIzMXxfDfsvUQ6srkz6BLr6IL1RegFIxiNUfNv2stlHLpW4j4TVz26Tgkl8CWf+
	 ygR7dgR6orD9ydK7WSHzn9ez03kuwwMjSI3wPy2/1jIdrhA17ih3vy7GCf1BlLHdbeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7shhaVx;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6981D606A329
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 00:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6981D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e7shhaVx
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso3174114eec.1
        for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 16:14:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207254; x=1797812054; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=e7shhaVxKKWOorVq4RGyVVjHqvtOetOn7w/uSdUXuEtEKrjNRvHSv0UPSqlj9Znf15
         /+zDiY4l8nbYBLgJHRoRwDIzLXH05mU0Hu1Cox97i3L9CcYlCo0/pDq/lo873QeizlhF
         ayuwaz9xR3YHs/DY7dDIJ6URrcv6khzsMcvCay573NVArHKUNtjKh5HIo+rQHcYX2J1E
         qmkeAaBvQNRpq+K+2/lJ/LvL/xiU8u5W7m/CYhJogvuKX4dUYDycdaQYiYLuYCQRWvIS
         kvBNn1w/XLxD/XlYPgrzdb48Fp6w8WvQDcuK+xqy3NEcSTZmFrqUo8EIc5bPCuKE6ju7
         aMZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207254; x=1797812054;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VZcMkqE5HE44sFeGU6HoaAyUciBjtMVSmVdscy+jmYU=;
        b=zNDsD5+Mt3Izby5e7D33dsmYE5jA381f/NoDoHc7VYW23onAUs+eNyQm6Ol187HMBG
         f+lkRuArxaMSTQOQmW1aYnoxAMXN/VryQwoVKKeyOxjSs8DXZqznAj90GLPEV1QWcJ13
         v86WPvVb+RDKDxxYMEmHe7HNFk1x9AWLPM8JyFs4ZxnLWF5SVXo3QA/CghRTcSgJe9+m
         /5XM2eg1r9zMvu+G4fNlgCcgjMzS5wT/eTENEGd3LpkhkGkLndJq174tvPCUyQXku039
         N7q9ZIA0JJxRvYHIIwQFszZKDWktTKC7ZFO5/NuLaqkQt35Jv2nA2WRA2IxtOjm3hmNd
         rjoQ==
X-Gm-Message-State: AB4q+uH94tFbN95pTxBKlZJUyv1j/ARDMpwaEbXfWgk/DZdZBQb8NCTJ
	L12XX3ATZ43IpqLyUhY9kX35RXSL1bqozuOwebZdPYZ0/IpEUBLW7B17hLwn5Fn7kGw8pw==
X-Gm-Gg: AZFdTZeHy8bFc3PyG+5sdQB/TdiVQz4oPmCkjkPuOkpuyspclCntTpGvnWdCRI6hh6u
	XGiPbLrPeSxY9ElqPagb2W0pjhs8U6+KO4wy2u/BILifjyOdz17lkvQJgwQe/Cx3DAG0PeKAZFI
	K16oTPOF2D55O9zs5go6Fx/N8OFUCkXw6oZWNe6KsgcUKKQ01aEi6XqovB6BbK2Nm++i4kld0EQ
	Nk4M5H0cbq9/mq2LPx7QqTOclwQba6lwAFcbumcAYduzEBEmE7e7anL1DpfdfJY/iQK3RxSHnFq
	QWOyFXvZVnHV7l0OukDj1APQlzVe+D4ntGuxKTEuvjbht+pbjDQZIHWCp+hUo5QgTy26iYVVLNm
	6oEgG/JOZHg44pn2pxj6afgJo/IBzi+L461GP66oxV1x+fTJSW+UOK68wWZztPypy91ElEuvGml
	KB7Yiuryv7f0I7wzeKm1JpM8H1GWrc7ORMOsYvx+6Ogyox6c3UTqWI5km7Z9UYz+2Kdh+fxKewH
	rdrSOHIypDv9IbID54byGNk8RVVoqpFY1UrLHz6rBKVgQzPS7Mj3iuo9FVO+olNrQwWduIiFJMV
	Zm4sXJUHSlbWMbypnj9Wx/HiJbvXDHvNwo4gLxMNwb5u4bfBMEvUXXmKkv9oRpPheZosQmEpISN
	7l0g4HbEgh5dfwtMNtBFZhPlsYpVcXT7aIF5hvX2JIrznxxBCzO4meQRg194xEccMbXJ6ujhHq2
	uxYU8hMtiZ6NMerEY7Amr+Tp2LFtISRSgREK/97sJO8F8TC75sd8KzZZz2USH3zJKguS/MiCmON
	KxM
X-Received: by 2002:a05:693c:20c5:20b0:386:b076:a940 with SMTP id 5a478bee46e88-389f496748fmr4856354eec.26.1797207254382;
        Sun, 13 Dec 2026 16:14:14 -0800 (PST)
Received: from runnervm5g69j.qinqkmn441aulnqxoi1sdzszoh.phxx.internal.cloudapp.net ([4.249.18.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f7aesm36815862eec.6.2026.12.13.16.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:14:13 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 2/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 00:14:13 +0000
Message-ID: <20261213-raid0-2@ylh440104.gmail.com>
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

From: Chandradhar Kumar <chandradhar.2003@gmail.com>

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks.  Move the
existing device count validation before allocation to reject invalid
configurations before attempting a potentially excessive allocation.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzbot.org/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Chandradhar Kumar <chandradhar.2003@gmail.com>
Link: https://patch.msgid.link/20260907132936.6677-1-chandradhar.2003@gmail.c=
om
Signed-off-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
 drivers/md/raid0.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index 343ab69..67a602a 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -73,7 +73,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
r0conf **private_conf)
 	*private_conf =3D ERR_PTR(-ENOMEM);
 	if (!conf)
 		return -ENOMEM;
+
+	cnt =3D 0;
 	rdev_for_each(rdev1, mddev) {
+		cnt++;
 		pr_debug("md/raid0:%s: looking at %pg\n",
 			 mdname(mddev),
 			 rdev1->bdev);
@@ -137,6 +140,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
+
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
 	conf->strip_zone =3D kvcalloc(conf->nr_strip_zones,
 				   sizeof(struct strip_zone),
 				   GFP_KERNEL);
@@ -195,11 +206,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
t r0conf **private_conf)
 			smallest =3D rdev1;
 		cnt++;
 	}
-	if (cnt !=3D mddev->raid_disks) {
-		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
-			mdname(mddev), cnt, mddev->raid_disks);
-		goto abort;
-	}
 	zone->nb_dev =3D cnt;
 	zone->zone_end =3D smallest->sectors * cnt;
=20
--=20
2.43.0

