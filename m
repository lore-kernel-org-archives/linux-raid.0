Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797207197;
	b=oPIqrF4MjYZP0tY1EK2Dfp/iwzjvgW5sjzZmXoDVvWbQoycC4GzgpYjRDHY+yZwO7F0F
	 gB0JFs225SPFqHcG9ZbBexmUzZAsFeWme22WuOHqx/YBkJ17UCI8WOKTWXh1EvEecw0rd
	 Ow0hZF6VkpOOd4L4gihEfvaItWBjlezfyof4TYVJi9Me0QrPgtqU3VbkswAo81dIKiUKG
	 un0GYu4SHDa13FRNZLIhnYdTV27lVlWhHXd0C8sQKF70O6HDGPuL4LXhOX4WVqQOS/Hap
	 FxSAm9318QSuRN6DWvlyNd1WAryvgUf7kEMXvlqoMzsZLyBOAaAUqXtwA2M1FLNH0Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797207197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=KJX6LyGijJCT4sAXXci8FOyiHrVtyWtqu/Nw8i0ainI=;
	b=SgsoHF2hFMDkPWTSB+kP+aRpRKlI8zXjor5Wg+YP/yimp3jdm6XM4zNC5alnPeL49nBH
	 iE16aYAb17S4Vmw1VgKOmJQWaX9wBe9z7G/Z7YTN2YQLKxNDOjh6fiJ9qdrP7kXF5xYGM
	 PrsjwifzL+5+B3F+8CCIszlE2l/377SEBG8yF/Sg/Hh3n2iqa9PdWyF5+db8y0eIjirB2
	 CubFqj4DBUIfdzuvuOhYWf6Icesigg65RfqzuPaZoejD0GYFuWLw8xuGpR6HCBlu8nLlC
	 R7tX+iqPMsm4fNHhhf7cLOek/Wvq6L/IIYRcxZobJ9+AY23u17m/Ghh9NEg7f/CNXdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHtXJ039;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 055E5606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 00:13:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 055E5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHtXJ039
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921cf98f9e4so14925086d6.3
        for <linux-raid@vger.kernel.org>; Sun, 13 Dec 2026 16:13:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797207196; x=1797811996; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KJX6LyGijJCT4sAXXci8FOyiHrVtyWtqu/Nw8i0ainI=;
        b=JHtXJ039+CYNgumLxMX44OVJuV2/AdSeSN5s4ai9mThfjUAaF7YIofTbLMvv/mgDAw
         LaGkWj8TFlo1T0la8pCuLyIIv+nAGvZMyEnoddYGPz2NXQCCMgHvVh8KxwgvqbaUFEkE
         MYXKcocIfTHQrKCVVFUDdPvQRplECxfp/oTZPETetplhQ3E/fqIJ7YCA3fH3ouwXjeno
         4N/ikAeKdqARfL6xbTNUsdhb6CMx/CrPhemOCpQ5Wh0cmPaWpYeKEJS+qsRntsW6q4gE
         yunQHzOPsy3tFhKDBYSvIGMXUU6GAHnXf6R/ZqXvtYpsFyVpfXl9hDfTjW17KTWbWapt
         yTZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797207196; x=1797811996;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KJX6LyGijJCT4sAXXci8FOyiHrVtyWtqu/Nw8i0ainI=;
        b=efbTQQGuOXY4MijNIYYxik3lluc53/Ogw+sAcvhDilCZi8LBplmGAlRBsO/LDFKPi4
         Q7HUlpKTBn9WcrPXId119Zmb7inCOq+pP3gJ+QXllpXUKbhjsdJ82YzTDdKwYH+oUmaH
         TBEeBeInNGWlXYB1ufAx/cxGukIJQ4/RnzCI0UT917IVwY2g5p+Db9Odg7XGXO+kqXxV
         R3TezsMz0BpIJuo6kDppvT6WZNxAcBDITQ+t5ZXQtExPsS/6Kb8bKLN0YeXU09o9jtfU
         8sVpph/i1AGqpKiI6cBzkWC68+ZKuoF/KBK5MVy9tCJMIQNwm4LNNurRND8K6gMMaUd2
         uvYw==
X-Gm-Message-State: AB4q+uHwi/+aRURu01QHDJKZtm5vI1No2s8AJ6ncmj9k0VFpownyyAZH
	q3bfyVPnCXvkIPBni1QkPLkZSbLA7a4i2Nq5ppYvU8CoYsViXkmeA1IT9omjbQRkNkM=
X-Gm-Gg: AZFdTZfb4sHAz+z2tbQoqsMX/qjy3ZSpbuc3MfvyrAeotehrolYAeZdukRtu4hakmoK
	9UxvMM0/Wf8odg46kQjjYREPFh94bZ5G6UXY6U7gc2gOW4JCQ5Vt1/I4IHZ+d/S1xsCG71WRbiA
	bdpdgkqQK+s7/MMAL6Zb8cI2AJbqDNZ7eJ9A/byLre30EhROl1Jk2/UnhbgRmyIsG9cxszk6yMo
	xWv4NB0H/UmRxkCcMsSAyal/y7hkfwT8C/w7iqemIHZ8yIBCBgKe4pzwEACdNqAgBgM749h2s2F
	SLW7uM0x63NikvLx2lYLNMpTw0gSNug0bAh48431ghcNnVJIekWua20tPhQlyX3rch7xpxSo4YG
	lfmL/Q18UkH8x1slN08F+F7S2zlJaOeWffWDrOQnFIlinrf0ytWbP+zJMq2jkMnKThEHpJ1roOc
	7m1+Lc5nmLvyvOwpKFF+s7gm3WFum5LZcW0ovWl6pQoDVCpzP1YOM2o81yVqKjm5tm8FxzLpW88
	mbHWkuaJONsG+niYchpooR/PsKJweXyHrNweoNgSoxQO5BovmKymWiCVUzGxAEB20k2/BV2MwS6
	wEI+KWbexYVz6gYGTZHJiV4nSiVavTA9hIwxIgcaVKUVaH6VK9RkrmFqx//XVPudeP3m0FcyAUI
	vruLw7qXWADgw+Pgiet0mYI3lX+u1Bk4IVrE5nk47cwMtla29ERLCYSKPUFHAhFC8WjFJWXbBDQ
	hzSwgq1vqnuxnlmQApbxUuVFFJKbXVHQ+fiBMYT8Bly78/OQgNk7MyBjQddBs+eLexGaTP38DZE
	BR9C012
X-Received: by 2002:a05:6214:3d8f:b0:923:c251:9123 with SMTP id 6a1803df08f44-923fbeafe16mr95994686d6.8.1797207195969;
        Sun, 13 Dec 2026 16:13:15 -0800 (PST)
Received: from runnervm5g69j.yylovb31rw1ebfui3h43yzfmsg.bx.internal.cloudapp.net ([74.235.149.149])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407b74226sm23332526d6.12.2026.12.13.16.13.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:13:15 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and devlist
 allocations
Date: Mon, 14 Dec 2026 00:13:14 +0000
Message-ID: <20261213-raid0-1@ylh440104.gmail.com>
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
index e443e47..343ab69 100644
--- a/drivers/md/raid0.c
+++ b/drivers/md/raid0.c
@@ -137,12 +137,12 @@ static int create_strip_zones(struct mddev *mddev, stru=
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
@@ -287,8 +287,8 @@ static int create_strip_zones(struct mddev *mddev, struct=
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
@@ -369,8 +369,8 @@ static void raid0_free(struct mddev *mddev, void *priv)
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

