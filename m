Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757481;
	b=GbYHHNJ02EBu+suyTE/J9Jje4RVv1qcvi+F1OQS8RaTi/h+wH3IwjfMGyJuAJn72LQu2
	 StZJ8yAFH1/ENojr6cj9GCmEg9k/0bDnE17jeaggXo+x3Rpj5rdRAlKOa9USZtdzWI4du
	 ekj5e6yq8dXbX+/S7ZhvveKLt0PqEd4SmPU0WOzThOumov3sIvxBlKIQZot+1IXodc5sk
	 MlumN1JCzVSbY7OUvr0+EgRAB0i34SdyZdMGOd7IEKDIUBJU7k8mlPGnQHO2mWACEchLc
	 qgM5izvRK1Q3mLyPBXvRXU/P5pNctcnyiRpSar67Q1TrDmXUr0ufw5Xq86KR34gby4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=xrrvzw72H4p/cPxsHczZgY28aNEzOsQiCenpYuriqfQ=;
	b=sX2lbJNeKUPnUvG6NUWm85MMxmDgbobu730nBV5EkO7gVCV7dw6yW1zPssVAtW4QJ+sx
	 Uj6tjw0uu9d6O5WEgBS9TRDHTT+jqr6PCmBQLCpGWhlTsZUvWnijNnNaSChLkmOR9qfnk
	 Iq9LLG2gH9SnEVmlPwFjT/4+zFKPXU3weJ8koVB3iP2+0X/+Y7524/fPM1s8VhGxwIucl
	 EmwrD5yweJrghbkENrZndRx1mxa5DZ7dJuF6nUYkkHVU//v5oUy9JESYMUa6j38M7g3/+
	 MzcyR2XYkkqR3kzMGkZctHIcEUUVpdrVHiDR+MU2Wc1xD4UnlGx2s5jcIpf9LOxeiWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FoNaee/Y";
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4552B606A334
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 09:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4552B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FoNaee/Y
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866259bd6eeso2208549a34.0
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 01:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757480; x=1798362280; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xrrvzw72H4p/cPxsHczZgY28aNEzOsQiCenpYuriqfQ=;
        b=FoNaee/Y1IGPGLfLHD1Z3CWGRCMHox3dGr4OVi9krLlOO6vnH2245VrdrnkS7j0yvy
         /SO/D3DGflaTuXI6YXo9enS97VDszcudkmnTkieQ6SU7G+ph2wVTFAHcqOMczRLzDqA1
         XeyQmozM/C0xf6yIYKgqibmOl4C/3NKfp4ntvV7wIQKN0XQgTHwLZKEmXUhIHlPO3a1T
         vMOOQJ34wpkhyH0uM1syp4La7DfZhnzQz2updmblsA/gqpxhqfINaCVizF3mnJoAP9hD
         F7U2SBNNALI+QjBp/VG5ijY46iNh/nNNTbxSJfL0aDss/wTujiQUp/WF14rxRGxMQeLA
         wPQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757480; x=1798362280;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xrrvzw72H4p/cPxsHczZgY28aNEzOsQiCenpYuriqfQ=;
        b=KFxWxDgRtsvsLiXqQ2nv0KjwiE3/l8nbDKEFg0BJWUTuN0CUNE99YXo4ATwAkV+9wB
         zrZI96vR2mnaCT4RGQcGQLiD3BZgb+fWXNj4i6A/6Jk0r8H6NtiiO37QlOwrXrSM0tZ6
         mmghz+YO+hMmh7yGSRUK/n+yjCvyPTkwiYmNM6xafJHHgFmwbau71BYmcc/7njQ5nFXb
         NeFnuKc7VbSeR6LWtIRflj6BO06VHbAAaKu1DPstz+SRgg5MjkrLIZrjj0vuu5CEkqb6
         BVwZCD2E4MNMqMA6bajhd5p5avPzhoP4SKxTYqeQ/oP4I72+eOf5XcWFauaM8W7ug0M5
         i2Kg==
X-Gm-Message-State: AB4q+uGoLqdPDo9O8yqcfFGC6UVNzNqqiX7RzTYWTdmXWDNiY8Lh46Ku
	JWkhZbLi3hxb6UPz3QCEhHUzRDPG760EZh3iUo2FnBhIe/kdCUcOBweR
X-Gm-Gg: AZFdTZf1C3lRBrCEFD5KZYar9X3hUbIChyGFoct8gdqgBbnY30nhrmG4tNp6JGw5sQG
	rLl7n3Z8U9/wlV+0JyNWW0eqtraLSwPECN/UKW0Na0StDGUgfluwoT2E5OsR6YcMQFC5VMgSuXh
	yrQKuc02tRdEC7n61JX9m99fK/ryMXbMIkeeKnhcY3Ywt9dZzQ54bpENtKFK9eWFKuHfvICMduy
	x2G7dpBbaIt0SkCg/nP3uM2VLhnB/GT/aUX28gD6aqzfrzaUH/IE71x/jmjKynapBp05LLoQr+C
	2dQ+kzMeNWKp+uLt6XKATtxTfjHPn3QQFw3j+KcC601wZI3EI7PG3B4qNZ0Fm74mtWjqNBZ505i
	dEVEgJEBfIShl1Cep9SbRzw4deYWGMOGV3snNJHLYzQQGJSP+T5T9WN8zvJBReXwSQBOIIXQf0V
	X2UjxlGD+s3rtoYJRZmxj0kqI1N7l4+d6hK82IMJzLQLaBrvGEFIxxtMFvOCwq8xOQ/Lxh1i3Ki
	OydSwkPyUArVn+0kuoSHHA3TpDwbGrGadmdx76MtntwXbwyGrqs6whmew/jb1xkL9Gc/56d3bPG
	Ki+F1R5xVyMa0et8gam14mQLp5nvmPvykG0XpJ9XiGEEjeSGvP4qM7A+16A3gZKGpE4FYnMcTzI
	3CAHy87QeaFuz2rpj6Jr0i2o1YrudIgd2Jmh/hrpT16knujnBmYknyloN4/vUCYkctdFr4aU0H9
	6mBI13qiR5ryBxpB5QUdLPuG3vgHfkOwrfdj7gyi9U6KTSsOYGhkMayJKh8pXn9p9GWtsYwnk6g
	XpyTGELRy9BUM/VN1fmxNSL0Zwx
X-Received: by 2002:a05:6830:2706:b0:862:b748:25c2 with SMTP id 46e09a7af769-8664baaaf48mr3140773a34.23.1797757480135;
        Sun, 20 Dec 2026 01:04:40 -0800 (PST)
Received: from runnervmee2he.gemx50zvngfulm1ygyswaumeqb.jx.internal.cloudapp.net ([52.183.222.145])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1ab7besm4493005a34.5.2026.12.20.01.04.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:39 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v4 2/4] md/raid0: validate device count before allocating devlist
Date: Sun, 20 Dec 2026 09:04:39 +0000
Message-ID: <20261220-raid0-v4-2@ylh440104.gmail.com>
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

