Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757486;
	b=kmrLCyHu1ULBS/mmBuR9OOnLGun7XnNqB+mfLZGfBFLmJE2ShRYc9Ds/VBanRt21EX61
	 fk1EK6n+UlU8lgQ0XUwQnhFp+13lQX+ydpFdgPvNbjz7/gvpR3eyOWcnNmvVyMwNQUTuc
	 upz1TrZrYyhimcKrdL77n9WH2FNoEShFpkPUDW226vhVgxZnDTCOp9816TbpkPJClsdbT
	 rGuu4qLick2rk4+cADSRpYgz90kiY6+gMoCcG2/8SC7Bkj/xupshMQGalR5fHjpZfBlLX
	 Zcxs3EtkFNX/GNSZwmmw7vTE0OybOTbVBiQZD8tnXUUkhGrhzisIu/9AKgCnsFWDIDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JIKDY33Lq6OSW920t1ASIwrv7yaurDcnIpfREwda0jk=;
	b=gnqQ4UYBoYajcHDMgMJsr2a2T3hN2MkovpTSHm5U8dfWRoTFbf0OH6hKCWMppYJGG7aY
	 RH/lQKBYxRh5BQwYoswtfcozCRu1eOVrxAjiRQi55vWNPyOUW6CIT7uvKpMzJhA5VDoBg
	 2PKD23r1aqvjIECMkQOaV8mCjUU4iXoAvuCQexoBudt8lSMgbgej2QKNiWqrws8yQnr8t
	 5YBTp0+Js+aefNZ+9kVMLBJVKubR+3H+6uvfpON4aV9N3Jr5tdiMx8AdvR4P18Yhhrg9p
	 /TA34VSOWr2mPH0Ixi1CDO6rTRQyaTxPvow2a3MK3MkGni/1Ogu9/SZygNuTIRvCK9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm1BDt+y;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D55606A333
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 09:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D55606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cm1BDt+y
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eba406428so36979681cf.0
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 01:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757485; x=1798362285; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JIKDY33Lq6OSW920t1ASIwrv7yaurDcnIpfREwda0jk=;
        b=Cm1BDt+ydfFr5ZGRiDaX1CNmHYxzTdgXS4A1xfZKfhgJ/hZu+vC/WhX/OIBi8yqGCw
         9hJNunPb+Q2apo2tlfi3DGG+iFVjIsARiQ/hOcqvFKwOWrl1Ezd3cu5ZVbzITl3gvLC4
         +UmcfyqpN5/5dtR/CYBtUK+zUkhQyiq5OXMSZrFOEWreZ1LdEjevjrMMl/FpmR3q/94I
         O4AOUPkU8zj991KAQx6RoOwyHXY6uom9XmRAlkSpOtpTXPVgPSpPwREkTXnUUL2LR+mA
         A/iExQzrRR4A3OV2gD5NSmM//+2rQ4RhbO6oe+nv2joCqqti07xfN2cvNA/cttM2eRl0
         gRrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757485; x=1798362285;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JIKDY33Lq6OSW920t1ASIwrv7yaurDcnIpfREwda0jk=;
        b=pWNZhn0/2BhwTIuo5g487JPOC3mb466sWyEB4B7jfki/e/u4pgTj+N5d62n4cXemBr
         upXkjSWOhodxmUp42IVfDDhEDMS3A09f5Mu1xt76N9bAILlCnovQ8rNvd1uvXw6oLidL
         7wQHkYklxy7+0PpLLYjRoqOl/q+UreeExnD8xlTihYl8D25oJx5spVgzGGVHf8nIU5Dc
         uCFbYrmeBp9tgBOpfOoEDTlPq2ChJrcWyJRGv5ph2mEgFhI8UMQLUIXL6OGRwggtIbzx
         nszEXRFCXcin7AoPo/gHQUwcQ4TdjHJFQzF7cSV0O159z0FLMUjsVQzEoLzuM1VSnBWF
         ldkg==
X-Gm-Message-State: AB4q+uHh5zsQLiQumT1Pr86rjnhZ4NFQx9izrsFrquOgGI6+6oVmqMDm
	JMmiXXcGyCPgWiKGfQ8mc1ielF/5+UucRWeR+5fo8aPgoOWD//EPoBeQ
X-Gm-Gg: AZFdTZfDx/im5Lnfk5VP8UeHi4X8j/CNAMFvlu7b3L5vUFVqgEhbgDL4bv5MbTIsbQn
	CrVqeqL3CuCHcFrZIjgSTcIX/az8Ze3NdUaBvf5KNTCrh8SEeeP1bfQfRM93eqMOyN3VZ1g/gQV
	dbpon1vgzE2D2lxEofJ9NKW08uLlxH7bLj3xkizru+wlCVX7rs4zu3QKb7Ra80YapeQ9uYKRT04
	9M9AHm4JPO82T6UlUkefQoWvwcAlzV4Dj4bmVJZde8TK8cvtPnJio7/ycfgKTmwAWVjAuqNUKtG
	7RQ7Hho1fdsz6I2NYJTzWvUepFGUw0jIBsdjTKThFxNdecN3LxlTR5uRBac69wqMfUySHMCl/gr
	pTlwHjZ/ruZK5MJ/c+ZFJQKKGoMg0vbEELUOMVa4g1OzqoavuUNvyvq9cKyZHgLYxIGcRQC0Aqw
	sxz+lIp5FKIUvAlfdKBMw0gWOW614UQW8K4HBxqm2J8pVpwYec4ebJDBMW0bg+MgODGJlHLlwOP
	4U3soy00HbJ/RdjeE4fqX62JUjzsTt3UOHM/w7lBhsyyERmHy85XBRTwkJl42bnJ0REaehY4Wxn
	aYON5vMVDCW0fOBMbudsOkGSXlw97zO7AY2Tc+3lTRcsjiVmLHklbjXROqDmO7NGabpGk1H3amF
	uKNlPdbfA471bDdCzaNeQShEJP0W2eU4SaRuGToBCnFGzFctL1D4X7qIpYcjETN1ycExKrmClUK
	B7/a6SUTBA3FQRJF7s9Cgs2K1SO4SyHM3Vre2d9Hm2E4Lpy72zlaGRYGJ2UvlE157z/Xh6wtIVi
	R1foFVNsH3Fl9qtQ+KYAyQSIW2wyu9NRN2vpTDkmRIoJRF44A==
X-Received: by 2002:a05:622a:553:b0:560:2505:b128 with SMTP id d75a77b69052e-5606c3905afmr60164551cf.6.1797757485353;
        Sun, 20 Dec 2026 01:04:45 -0800 (PST)
Received: from runnervmee2he.0au43mghesqeloigse5s542uob.cx.internal.cloudapp.net ([128.85.199.229])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm28385051cf.13.2026.12.20.01.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:45 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v4 4/4] md/raid0: validate device count before allocating devlist
Date: Sun, 20 Dec 2026 09:04:44 +0000
Message-ID: <20261220-raid0-v4-4@ylh440104.gmail.com>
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

commit cf5963d6781ddee4c59a61debc459fcc7580f7b6 upstream.

create_strip_zones() allocates conf->devlist based on mddev->raid_disks
before verifying that the number of devices matches raid_disks. Move the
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

