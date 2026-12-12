Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086532;
	b=mNgbo9BAC2yzNKQ2W/qoY6Xh+N2UywaYl1TxHXQJ9EWhF7KRNUYAjOb4BBBojEwVUypL
	 fZdzp4jiou7Gafb+sW3gr1FgvxxjLKnXq+BV86wvcq3w39GEE2ZIM/k0Aw2EKWXXnhu24
	 5cNQ+ZZayjQjbENw394YZtcYIG+nL8z2y9BZZ0X9s+y3s6wej+gSWjebrq4IYva5aTuf+
	 89f0HddAwlfjN3JI+pbhr4DomixbwSCKtloISho0s6DhD/KBNffce32ql1vwkzHzg8N3b
	 p/7BtSJzAzSS0pRDtZeR/EN2adBgbv/WBN+w+nXFgIpjQHp+6sLY/xywNo/0nditv1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OLfEDrp7m+iCao/XpAIJH8bQXqP3Qxps6GoOS2RQXOY=;
	b=22cXWgr2GZbI/+3yMkafpuVhuSZoTXdzJRlE1UeBTIaaiwxNHa1U7ocAFm049aVfhDGu
	 LXXmcdEEAR8VRpgbqKDR6lzHj/oYHvfyZilOV5uvXkqhASHiJKFHP7UgomN1L2Ngd7D4C
	 nCLXEpgpUrs3/qO2Lv1YXctXnmnbBip1kpzJiZCuTZ9FwuoFKsnNY7MKozzx4FYD+QSP3
	 53C7L++s5ybgDN/LbIUpzChEpDL0hZsdzABKNgnsl/QuYmW5yN5X3uk6AK8JVRxBkRlKg
	 oLAV/RGfc1y1N9knVTmKKz59sbO6ZFX8PiUmmFZdRUIlUgwpcAzJJE9w6of0OJLLC2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k4PEFb/3";
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D08606A325
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 14:42:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44D08606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k4PEFb/3
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213f004a14so25018066d6.3
        for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 06:42:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086531; x=1797691331; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OLfEDrp7m+iCao/XpAIJH8bQXqP3Qxps6GoOS2RQXOY=;
        b=k4PEFb/3GBJQv8h7Irf8G+oSzLyfXhZ7g0TVNzmezUdzyeV+hdKPBW5nbqw9JBjteA
         SazP1xO3Ot5FUEbfqwB+pZYnMzz/ay2+WgSTwj77jHrN+Sdj8AtixWEXAQCko+oH02eM
         b3tgXFmP8Ohw3QTybBOl1zChOTeWd7Ft3+XK1Pb01bg7R7CV7huX5RT4C9ol+ql/sEHQ
         fxAmbNmVUNHP286+GQn1d5gkjOjg/334QpWWK+NS0rO4B+rcGnrT4C24JN8ZDdNCNrTM
         y6mfy/wlbf0DoXr4TCselKoiQenfmyvsUkFYyBuNNtYSN52oHF5M9jHgk78P8mWUfp52
         v6XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086531; x=1797691331;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OLfEDrp7m+iCao/XpAIJH8bQXqP3Qxps6GoOS2RQXOY=;
        b=oiUhM305YMDSja7p1I0Wl6a8VinnBgzo8m5v9/5xZifJAR/Ps3OZrgDQ+LSMSFCENh
         PBxuA8pDeQXmf2nVrTSOrPHSdQXqbHnywHS3VQEOSRjr0koiZpq+UB2hRspEvfZolrBq
         X0DPPvLiKgk9KbA+fwEw1+U49FGzp4+lnmpFM0nnQTBTGYtaIdILxXeBKUcikdCrsScO
         ZvsQezgWf8c8nplEu8R0gI0Q9mZPr0iQORImXXbaKlwXX6vwcq++uMxn+Scp+e0bFwxn
         cSmKpRDjWf4ikd8I9DPsuven5RvzFBag4mScJ3WhGTKIPMFC5IhMkXXg4mwoAPzyXm9c
         FjoQ==
X-Gm-Message-State: AB4q+uELYHwCyxp/2o7FprYG3SHUfNe3WAPmbfd4hjWhL8eNAVcOPshS
	TCk37fyTuO+gnKIIWpqzj+4qIk8p7TyL/JeEfYwORhln8/vYKvY+YG9Q
X-Gm-Gg: AZFdTZfetGusuxJ5XCb2CthMWDCRSuvMUqNiklbpGE8099NUtdBQU3bKgnrKlzen9r5
	tRoujM47HF+6bWscNj0iJtXTTvsO+YKFJIuzezp0RO8MctZYGTEcqWxt6bPS9gv/xBtx4huC/z4
	U1C2o2klgTtgQRDECeJwAa2b36Wr86F7dUr+RShpjsVAXgMa1DDXXnNZuQ6RH7cEBo5fylaTOpf
	uStM2OEk1zJFld/AVSIksCNbuJAHZMAdtWINWr+wiOcnXRDvXXnKCphDwdSoWsVJPmYJ2/PCv5r
	CzloqBL43TOaNWWkmWGUh/+hhc/IaDMGcC5Da0Hbnn8b7OP7Yov89laj7P4QE7qmoKZLnqjT7Q1
	hjlSzlJ0eL6MBq/V+wYfj0mNBZTxT2L95HJNnbkgRCkpm1Q1Q4keUtRgFO3OqFwh3sE9BZ3cqoC
	vRk6f0WyCvdFw9lf2jpOo/Gh72njDkjBNp0vKSG8MmFmJRrow/FdYo7MjRs1rnVV0KUfDoAqkVF
	QJA/lWul/Tx2AWlwxn4V8CUSKmzygu1UOn3bpaqV2h81CgOz0OdYLp7vhUrBvsXXmMOiOhVfWOq
	iUAxRGPYmjYgcwBhqvael/ziUrsNjA8YQtoq+N9dz5jrYeUA58vpc914q/RSZA/YdZR8Mu+pQVC
	OPzVjfhJovH3Tg1wyKdPqV7v+utW6swRRw0pxDB96nwMSr/OR3xpbrblI5RpgZdZASCNhvHdAdS
	1zYQtZSjuOpV+8ft3sbftM+kdbjhg6S/4bZ2ySUb16/4MOysvN2jmc1r9R0m/mcqKDSyI=
X-Received: by 2002:a05:6214:d0f:b0:921:e0f6:f780 with SMTP id 6a1803df08f44-923fc05e72fmr16919616d6.33.1797086531282;
        Sat, 12 Dec 2026 06:42:11 -0800 (PST)
Received: from ip-10-0-132-77.ec2.internal (ec2-3-41-210-73.compute-1.amazonaws.com. [3.41.210.73])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3dae3e3sm46073926d6.5.2026.12.12.06.42.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:10 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH 6.12.y 2/2] md/raid0: validate device count before allocating devlist
Date: Sat, 12 Dec 2026 14:42:10 +0000
Message-ID: <179708653043.2449.16014324024874452253@gmail.com>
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

Backport of upstream commit cf5963d6781ddee4c59a61debc459fcc7580f7b6.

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
index cdfc7e8..31e9882 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -75,7 +75,10 @@ static int create_strip_zones(struct mddev *mddev, struct =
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
@@ -139,6 +142,14 @@ static int create_strip_zones(struct mddev *mddev, struc=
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
@@ -197,11 +208,6 @@ static int create_strip_zones(struct mddev *mddev, struc=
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

