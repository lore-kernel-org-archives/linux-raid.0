Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291284;
	b=OAO1djS6HZd31svBOTBvAYTOyrPmTzorcs7pZPlNcXGqEpcd90cpTYfMwhmqGcm/rSPR
	 B8lj4Gob9mJPxqDayXoCk6KsuwSRJVcBfOmGJpqG6yygWiCRF8ocXvIckf/pHj+1oaWGp
	 FEhsvaUHi7KUpk9UFZLP2jhAvcuU+ng6q1jFgdMJ79MkltwRjOpQxc3XBnrrMy5yG4iyf
	 PXyb/rH8nG1y8+fbOysDBNo0FZKDCTL8uqqpgI+lTXWaSOUyJ97h+6tS7NX9BIE6dyGh1
	 ShS0pXozyOLLvpXMQ/2dXPfI35nbigorvNF4ANlE740e3K2aYEF0SUx1kgBFWYKaeOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291284;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
	b=ZvEpFECDvjpWZpxWpInG7A6jHZTNUE/AiZgZQrkZrNw5LREh1Jh1/W5zA4lWyhyiveQ9
	 /l5b7zJH/UcNYR7xiGCTg5QLvQNpUf9KjUPgn5RJA509lvu4kkBzSaKODGVbQxAKPNIdL
	 1jo3RF16dqE7+TRNoBDzuBMTQIEsoApIs5oOc+n7TcDETC0EsLEOH1YM685INNVkDwcZB
	 lhXxxKQwVjSbEuh6nXRfngsNY61sxx5CtyboWL3A7ElQWfBh/GstbgUfY2u+QeVO/BNU/
	 rNGPjQBbsRu7ChM6RPQOAw9TN9xPNCR7wU1OH4EztfCYk3JY+l6bGgQA6VEoRTqKijA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICgHtBHP;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A2E606A31F
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 23:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A2E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ICgHtBHP
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-943e8d35f74so17188185a.0
        for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 15:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291283; x=1797896083; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=ICgHtBHPhrRhZrHIISVyjTlU3vgLK+ufzPB/cTN7lfSSusGpRwWlSDCKp4pYW96JjL
         wOqRcIODtMTCma49v9Zq8G6hQrsN7r/3LwR00/zTAruyqXzw9uLbFXAaFEJNRGti0P6B
         DQVe6O1qDH2GCCoQ36EGgARWx9ki8ZYydsGfefXem2QBh4DfVL0juCVgiZl6kLdSLP/f
         N/cT5DQbcodLte+O+8x51VA0uevg94IXZwnpPqBI3w+1WULQg1K3cHHAwMeGngMa/8Fx
         BYfvc09B7k3ywTWw5cr87AspPSu4Ti0FzbuO6LaoYqUkmOG9rSpUMLsF1wSZ22/6v5vW
         ARRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291283; x=1797896083;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=viKp9NSYYBcLNATyv+WMGsPJEws38CBa9K1jkxbhiVtBlwWg3c3fxq90Scn72sC8FZ
         Tvogq2kYt2AqO4Yv5Opvlpmx1+hdLN+n53IVedaK8+uykrepXoG4Mh2J7ab5MOF7/+in
         xLnf4E8YgZbE0banOL1aZw/1xjS9ohUZ+Ttjou2HU/91vCZubRCGQzELZXFTtL3fJhKp
         +R3RE6yRiFpamlFUWdxjXpQ69qBSgQ1smn7ezPP1YHjAXMUcHBhsQG9yPkj8p2M9MtaH
         3O5wxRrmtLHHLvMy85IRAIxruedJ2Iqrc3sUYgmrblfrfVpzGxJtjbuFYk4gFSNM/tSs
         mDAw==
X-Gm-Message-State: APuU4Z8rtM5SjmWVrC1ycDj3DMpdJfJEkeqcvjhKxwn991Jt9h8iN5iR
	o6R50Pze5iHEoHvfgsGmz2oZbKdYYIjB7C6v2+HHnZifax83ewH4fgzm
X-Gm-Gg: AZFdTZflUn6zJtvUKIT8bbkwO60tGouWB63K8xE0rryoucFd5d2zZTV3pykY1dLxq4l
	g5PbKxzkJ1J4HOhfM7ZTnv+j2VQf5mDoRt1EXN5IWKOGbvNgG+2ratKZQrjbm39LaC7r8O1OPBH
	KeiOSW0qBtdd7puXYJql8gLpKQgysVgDWZypvi/+QJxRAJHramKW3q0o23rY3HPS+ROEMRyo2Mi
	iu4OuAJK6c/Ji6d8AJ5Yke7sS2bB7qinis4wpThde3zsLG4+lW06MqkpyMFZ+u39SsxxvZnNUus
	V0tKKcdKaeaXCuS0jp4bsnVn6zfvM8N1JquECyg/9NDHyb3cmbSp+B0wH25fwLftFuSznCCvHm2
	lkbpNORguOvLPS6jCtG5/QX0uG9YRBjdH7i4l4eS58RpT4ca58XDD+K4YeUNzMD8kogjFQ1nhi/
	H2jsQ33GkLtmxjjHBWgwxlUn3+Bo10dmTA5b4hP8PwXio0AsGiCTlhlWN+P1H3YANL77E3MXbOV
	jeMe+ucB3UQNf7OsUObQinQE/btx+Fh1hez1pdsdNgnbwy5gf2hImKFdvU+G8zD0hYcrQltmFyo
	MwKt6Ttx2O8nfUaSvXrjnvhmWrQ1sjVzKCk85MkV65yI4VO5u4fUXLB+pgK1Npm9zTeBOJhhaAU
	O/hsBTdZ6TfPF/SVWMu34oYjaIsdo+OVTeC1jekbwDOdCAIqGp2IGERYK75YCn1a0fxygXtThuC
	7x04htr70aI0/93B8Dm9qO9jCdbsbhZL8f8G4aT6Y5v29HLWCKnA7/Sdkmm0q3zcbDzJs1ETWhS
	fT/yB7qF7dcTj4mRnGvpyQpuHxG
X-Received: by 2002:a05:620a:a499:b0:946:1219:89ee with SMTP id af79cd13be357-94caead70f1mr56271285a.45.1797291282503;
        Mon, 14 Dec 2026 15:34:42 -0800 (PST)
Received: from runnervm5g69j.isxqyskguh5ebhuzwzxdfw3jff.bx.internal.cloudapp.net ([48.217.180.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924235d21ccsm3416326d6.12.2026.12.14.15.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:34:42 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject:
 [PATCH v2 4/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 23:34:41 +0000
Message-ID: <20261214-raid0-v2-4@ylh440104.gmail.com>
In-Reply-To: <20261214-raid0-cover-v2@ylh440104.gmail.com>
References: <20261214-raid0-cover-v2@ylh440104.gmail.com>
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

