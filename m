Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207372;
	b=2pEaqxHWg3Ce8uYO7s09U9H85aVlZQO7J+T9FkfjGykE41HYgjcKRIH4bEoHV5rXPXnh
	 COgZBbcDdrJmhwEG0kXyQ/OquTnyR1KKbKHwjW5pRUaCmHS0HhMf7Rs4Y5mS6f+VrptXP
	 Ii1nPFARTeSru2HlZCJXPkeAfcJZ24Aj1asYdkKPv3nI850BTusarxzOep3Hn3Dhczlbg
	 37p2GtV8msA+jV6Zfj0S1TpSDu/DumVJfAqQNla7STeTq05s5zM7cdWDiyB/hL2hCPcKL
	 hEUio6DhrKXZZizZNrWgRfK/dmLFZW34pPdzPrWT8NjEOa96SoA1uue2Ec0xiaF7HEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207372;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
	b=TBkXYlNwkGkBmU2H6q+yAgevfkFXDl7v/S/UwOUXQ4A8agPPvJBzMwP88+3TND7FbfRk
	 vhtuBMNBFuaAWVE2jxR6Fo/5on/4p2x2nTKkZEEPcXS/+8gJLZNy9vkW7/4/mCYhN3Zml
	 84uX0t8Wq03k6iK8240/VmdRWkHdisa3ytkjz5PMbZo7+kJMZB2sMr0YwWLk+WR1ba/Gt
	 eItqNWw6hAoj/5xWtpk4WLknZ9Vb54lbfgFAwZe9RhXkBqBO+jlM2FuheeSZw3IEUP1pg
	 D3dxxy9Yv23eSpyS6frHWlCNh66QHvar0QD9jO3nQnduYI3kjE856skF1MgT0zsqXlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQWXyOgm;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBFE606A327
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 00:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBFE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RQWXyOgm
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so7063050eec.1
        for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 16:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207371; x=1797812171; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=RQWXyOgmGPrbHutZ4GMROdULaPHwUkGeX6G+IkoGLFCj706exL+CfrWinzo7PrQqR7
         EMK7Pde9yxcFjOMCgjvVgu97FSAZn+zFgRqgWaUsZonQHw4Oh0yOFb/Ji2ui/IGWGM60
         Gzb0N6oYmzojl9e/PRUHJ9PfpufebSU+q27p4W+uDq0eAYonjOLyDmoMHimMrrI0kJd2
         MFhfp/tQ2szVF338sIyQMJlT6ULm3y/3DuOZ2GJ6WyM+326fYmCGqyIb2LKzKBy86DBP
         DJ27DdtN83urknrJmJJ9KAXB2jnxJXKUFEF/wjCzpl3GtGZfM3FIFiB+pmxjw4q4gpF1
         ydRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207371; x=1797812171;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBm5S3ayjVnlY1UeX8u8cwG6ksG5lfJl1ZCrZuyi3pM=;
        b=sg65EoIBXsbdu8+ftYW4a+mJJ3pWBzzVdYwJ+MHoaih0fSyd7Pcc6hap8Vylk5uLsY
         7tfhuykjsCc6gJoIeXq33RWEsCXASi6FxIWB/HpYw6jifK8onvyX+FtD3mHkFVzSXF+H
         jW6NXlzryrtLvXlqw0n5j/6CduiP8hRcp/V9no869sJJFo5qt1SPxcXSL6Fpr907lZEy
         ouvZek7runKcHqNhVZ7XAOQF44bM00KLit7lhRrsXO9aJ92I4D7aDTfqc/X3ew4AhgXy
         Az8lAaW8T41HaqKmVMSUooGnP4rXq/r32uUgSzobRwxPKQPiQn+mBhpg7UcAbaX5RZ6u
         +ZyQ==
X-Gm-Message-State: AB4q+uGZbhhLDoDduZb6cw8Bi2Ypi+ssyoK6N7JYqa+6etkHeEcRmlWF
	4dl4ynX8K5iHRiLxj0CuNti88hgLOXsf1TBy+rP0zA7lcAks+Od1EbGN
X-Gm-Gg: AZFdTZckIoCg0f5GNm73oKriU5ykMDEqyIcjXiIJGpLiKUZxl7usKlcOA94putie4k3
	JO3pfLdSE6p1op7xGJggo+M+ijV0OOKi8+f+d2c0k0Je8a/2+TKvhzWS/sqaNIWG+S5ocUSW++p
	Q3zoJcFeTWMozrOXqca/I5Dc/Vwwgf2/3MIM14U1Icvljrnm13rE0savWyprJi/R7oDe5RBs+b0
	qv+RC8TzI6aIb17DhX4eTZYkimF8WvUSEVLPgUGi6/id5RoK69Nl2/kh62DFQZdkGxD1OX/2pkK
	bGwo6rIa/0BjK1I0/jdQolOF9mOA6gmzs+B9MQjhpLk+F1k8zw20asCrWAa17tkJ4EYFB/P/2ik
	fgg1LFSb2m5WWRCq4e3H309anH6B9oVzcJKEN8vc4TCqxtLL6F2wwRU2e9vlfAmIBb4PjioyX6W
	w9ppjQvPQ50U4eA9/ZtkxVAq3G73wVLkFm61NDHvn1UDzUM+3ma7IShZKfJM0+vC7aOGwkmYQdv
	SYBKEpLhEKlWD6g2bWO/mAuQUNg1pNO1MJ/rRdV9Tt4NvYq95I1Yhxid5tScPTMR6iWr+i0NOJa
	RUB57xfQraELz1axTjunlk2l/E/EtiPtWoocsBAC6yzlGtfiCDmWLUT7angNfbtn2j2voU4F0oS
	zG4Mma5L/ercR9VwfsT6SRYeTKP03TjX5aqYqjE29c80iTlYCH+y1zV9BkDwQ4KwzTEN3M1ancI
	Ab2l4D8RKry9Z2xBszHDnLLJvm+fR6fWpG3FBpiRLCMfTqEQJRSu07bIGhL88uKd1ZdrOcg02c2
	+j7
X-Received: by 2002:a05:693c:2d94:b0:387:6822:49c with SMTP id 5a478bee46e88-389fc97ad67mr6209159eec.31.1797207370642;
        Sun, 13 Dec 2026 16:16:10 -0800 (PST)
Received: from runnervm5g69j.vqiedlgbzl1ejob2pk40yn234f.dx.internal.cloudapp.net ([40.75.165.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622138eabsm17298811c88.7.2026.12.13.16.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:16:10 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 4/4] md/raid0: validate device count before allocating devlist
Date: Mon, 14 Dec 2026 00:16:08 +0000
Message-ID: <20261213-raid0-4@ylh440104.gmail.com>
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

