Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080945;
	b=GdEeacdQTRapkZoNeqZC4E1ADafYEFyXJ7Au9pLIF+56u6DF+kvqElDxv+brhxou4nv+
	 7KyKzcWbPMOuiHHrcFOB1pQE1KzEgemQPhjGa4JcRzHfefStaNRPEXth5PhTe8wrhrJgG
	 3oNn+XWBG0iGJEzYvXmlMrLV6ISQBwT18xl4JGTWw3S16o6+LQb/7l9r/CvwIDLWHvSlr
	 3sCRBPkSmf27GQ+zCcYHNben/I/3V/tikj+G4pCEYQV9+/lUpbkF6Go70FzDrIInIO30k
	 Ynkz3ijQv9zxVqLXutKePiOmvgiZHqd2CwHag54GaAeYNBVwNFVilGxwGZwayjhpxmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=N+xYgW7s+Uuy6ii9uF4NBb/eSA955wBLmXICzQ8XPes=;
	b=3n6DNa7xhOknkPZX/7Qs01IhiSx/dUNELHs/zXaBSe9fmsCgpwpZh+H6UD7JtnaauCuQ
	 3bzugBuPFYfLQg/C5CBi8jKTliUVoLBamaSNx86M7SmYDt9SVqKCIZoI+1AieK7+z07TQ
	 RD+p7CqD9CYtkdPnbEvAYfJ1F4E2LDIwBVbme6PD3yF6pgYdv4Ord3dofanILSXbCeiA4
	 jPx4ioMyZTa4g9Mf7lFZX9hwFqTcm79K3VnpX1xxvPenxn/hliYrKzAjWShamDISV07Vr
	 T3JUTKfxFTYQqBYhtJ2z6MTPcEth14nMtVago3tfpBwQi76QlbM5VxMJkhH/D+1vRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpXF9ICw;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3289D606A31D
	for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 13:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3289D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpXF9ICw
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71b945cc4a6so1135705eaf.2
        for <linux-raid@vger.kernel.org>; Sat, 12 Dec 2026 05:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080944; x=1797685744; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N+xYgW7s+Uuy6ii9uF4NBb/eSA955wBLmXICzQ8XPes=;
        b=dpXF9ICwDkBAZAiI5LHXI6Gssz4kDDJeBYP768X26X4tSAbwn7Ii8BeY8oEUECfeyg
         71WWhcyQqrGvkvbPCEbJrP2QFuCcZylcxFtzeQq+/c13NUxcdwPsf0MtO1e5TlFP21P5
         g+FwyMGNUNG89IwsRfkbKWQovstzoD+g4LuhPQXCIjnURtIFf8QfQREQvVVqAfkpCbQn
         lGygYr/42mdH6TV0ubZ9vIBxO4bmu2kktTnwhX0GuhBua3XE1npE+OizMN6rySd4KELY
         stMS2pMJ6CtHTwKMPBVBBRkrWsCI9YqXmLrO9J5HZviahmEGBbL72EfBcQcml8TTmlhf
         eFxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080944; x=1797685744;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N+xYgW7s+Uuy6ii9uF4NBb/eSA955wBLmXICzQ8XPes=;
        b=yRUQ+Gyuabo8/gA1v7fpgbH3jZZewAFY3SFFVhR58oHHJxsUQWSVolA8MTWE364qP4
         cpEsrdIqIs0vBIEQYvT89sDp3Oixrm90ufv/R221R5BFPckxcuUOiEAjGKr6BNg9CdfK
         MDcMp4YoM356vUvjGo2zeJmIoeQrI6u1f6BfGeHVL2+sZr15IL07mihFXrj0WTLWivXh
         q19ge3XqtqV4q8J5N10V5uy1JTbdE2oL0hFVe3ZP3i/oQhgPFomNQCCN7DRZ0x58avvT
         bE+9xWoSd47Oay/Xl8+tqdUnkaHMZPCPAFVbajsb8IXzyW7kSOManvn8M3tMBOyObgvC
         98Mg==
X-Gm-Message-State: APuU4Z8b2F2iOQV1xBJvtoHVqGA4sqt/S/h6NYWo+wAvqneI1Y9ltwXF
	lqlyh/+KP8iqsGlXDlUcOlz6Nlv71J2gDCg2rD+yaSz0TfrwHSMZwAam
X-Gm-Gg: AZFdTZfhpNHZfAHYVAZCaNUbUlJyISjuy3ch5eZZjYkub2vOYfl+k8+z77gPtfAAeP9
	9AGnBJTGxiJ0yz25kcm6228RmGCM9IAJfHi80PraaX8xtzUUn5MA9AiMIZtIYffPVL+BsIFCCVo
	HaNrP6K+JlQTYC0RBgztQxPatB0HE9S4WC6WeFtVMF9scurdGzNUPWZ0sin3+Nh3h4QTJ/b4JLX
	uJ0kDjqt8/U3IfTpW0pc0oc4bxpUnoRtfBIH8yxBMblEsbLhc3zfebmwLnqtBEreDlffG1yzA+3
	Quz8KpRaDCGUniWvrGtVeUUYTNmiANy+EN8eHvsvHN+sVvinexOUYt+CBPTu+ZFb441ixVNskjC
	p5zQuF1N6nV2skAeTK3MkkWebiraUPofVKcvB7YhADH8R4MH6FXPqjaWa3UjhUsrexvZIOcnD25
	9G9E9rUGVJRqn/2rabXxwJA3QGy6oTVw1VfIBMmmx6drJ1WUc/wTfc/OOYIftfWinxkd7h9zGAr
	YqLoY7hvLgrxZFtlbkLzj63JdHqguHlhWruzsu0cPql9G34829nMER0Dam21X6B3fRA4toHUlfK
	L0YWs2Vla9GcRLMd7+octQdARM8zM2p7DkM3xUqNzUqUbS3kCJPvMfOsuntBQ4/ACtfkEEQGjEN
	P1bz9XbpkZBy3EjKs17OJ2/W8cfvNKyqecqB65ZfssnPh7xYOWlX//c8b8Dg1Emz2lvhvfUdVcJ
	9PMQtv6AGjXK456Ob28jdsDrKGkZYkvZBWvhEzKlqlgJqnDYd1B2BDVsYLqFxmpiO3EyF4NO/8k
	fqWYQ==
X-Received: by 2002:a05:6820:200a:b0:716:d376:1676 with SMTP id 006d021491bc7-71c5fcc5e68mr1626171eaf.87.1797080944006;
        Sat, 12 Dec 2026 05:09:04 -0800 (PST)
Received: from runnervm5g69j.hkuyuibe5djurd2w402aoccklf.jx.internal.cloudapp.net ([52.248.45.163])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acc8ac9sm340020fac.7.2026.12.12.05.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:09:02 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v2 6.12.y] md/raid0: validate device count before allocating devlist
Date: Sat, 12 Dec 2026 13:09:01 +0000
Message-ID: <179708094104.2275.2948091088987310039@gmail.com>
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

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.
Also folds in prerequisite commit 078d1d8e688d ("md/raid0: use
kvzalloc/kvfree for strip_zone and devlist allocations"), which is not
present in 6.12.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks.

A user with CAP_SYS_ADMIN can set raid_disks to a large value through
SET_ARRAY_INFO and then start the array.  The size passed to the
allocator becomes nr_strip_zones * raid_disks * sizeof(struct md_rdev *),
which can require an allocation order above MAX_PAGE_ORDER.
__alloc_pages_noprof() then warns and returns NULL, and kernels built
with panic_on_warn=3D1 panic.

Move the existing device count validation before the allocations so that
such configurations are rejected with -EINVAL, and use the vmalloc
backed allocators so that large but valid configurations do not trip the
same warning.

Fixes: 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlis=
t allocations")
Reported-by: syzbot+a32ff75e417c0f49a8e9@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3Da32ff75e417c0f49a8e9
Signed-off-by: Chandradhar Kumar <chandradhar.2003@gmail.com>
Signed-off-by: Yu Kuai <yukuai3@huawei.com>
Signed-off-by: Yang Luohan <ylh440104@gmail.com>
---
v2: fold in the kvzalloc/kvfree prerequisite, drop the duplicate late
    device count check, and restore the author and sign-off chain.

 drivers/md/raid0.c | 34 ++++++++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 16 deletions(-)

diff --git a/drivers/md/raid0.c b/drivers/md/raid0.c
index efff5c4..31e9882 100644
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
@@ -139,12 +142,20 @@ static int create_strip_zones(struct mddev *mddev, stru=
ct r0conf **private_conf)
 	}
=20
 	err =3D -ENOMEM;
-	conf->strip_zone =3D kcalloc(conf->nr_strip_zones,
+
+	if (cnt !=3D mddev->raid_disks) {
+		pr_warn("md/raid0:%s: too few disks (%d of %d) - aborting!\n",
+			mdname(mddev), cnt, mddev->raid_disks);
+		err =3D -EINVAL;
+		goto abort;
+	}
+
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
@@ -289,8 +295,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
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
@@ -371,8 +377,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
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
