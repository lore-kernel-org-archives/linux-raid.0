Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291224;
	b=ZVNPiGs8n0ezYUWP9hlYr/nQupRobJBjGchoghVpAJAfcbFhv947LmfrF3nUbZsKyXmB
	 CbZC8EhGKvO/9LPn6UCqE/b7G42Ha+s6Orflhr6JXPtKzvRHIdps9h01FtQr9Hw86Hmgc
	 7NFXQ0zRj1Y4Wd0kerD9mQOKXu2N3ZJuu71LUEcpLMzkrLWRJbsIosf8e+OQYSVI+PaG2
	 EajDhmwcte8OApg43KQyF6ekJQN5g0qQIUX7vmbxCL81mhqQUfuA4BbaOUPcsvB8Kz/gn
	 lyIjBUScNmmZW/Ow0ugxrO+QkemSwqwDmUhrBYGr9kpGAmO4FLKdAj4uJXNGuRcnO6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Or04TKyNxpujpAFAbXIwFdQCxyNpz30kNmxvr7zN5zc=;
	b=XtAY43HDegmMlFG8jY/mHifbFqsF/8s32KajgdCUy5ckFna9JSsAWWH8npV6Zo4AFrzC
	 uv5BhWAy0JS8yd3f7q/pda7e5lizSlryjO6iRTtFMgHtkNLp8d+LJ19qaapCk0ZAzxttL
	 cKpIf9qPZeyrd6+qVa0YpUxmHdMbE152xcpAQuG1T+kjzarDgSr487oWkGzQgNjcBUgAU
	 SDBQbVaILFlnn2rSlu4VRGBhzRp54BeO6+acTr0/EDXwQCrEQNFyRaZJ+RF564Ium9/Ez
	 mrDi8xbBdHWc6iS6mrfuZYbsTjfeJgnml5PthhNfFVsVWkgK8LlZaME/C3t9rA4sCZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkILAmzX;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6057B606A31D
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 23:33:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6057B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkILAmzX
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so72106b3a.3
        for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 15:33:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291224; x=1797896024; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Or04TKyNxpujpAFAbXIwFdQCxyNpz30kNmxvr7zN5zc=;
        b=WkILAmzXeFdKbxtFtognTZEad9Y0kkyA8MBtc7MWHsisi0+dSnfLbshMLfPQXh1skq
         /2b4Qp3HQSFRfG8gqI00BpUDT7gZLjXCTNbiHn/S26nINR2wIAh5EG3Kt+bNQGYLnbwn
         Td8PkPXXzABU+LsYfTLHUMCLHaj7qir+y86VqK/MqEFMftliYGIPshr+G2sm8mMRcSVh
         HMm9Vr5q+F1u4DD51BurYnJxav25cWnkcTWwqq0cJobFDLYJxjcB2ipqwUW8pP3NDsYu
         OkLKyfgcVax69khLq7OzikdgdS7nfhtm70Ihwk2b+MGE37c5keMgsfQ3hRN2baHg3FbS
         qgkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291224; x=1797896024;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or04TKyNxpujpAFAbXIwFdQCxyNpz30kNmxvr7zN5zc=;
        b=Uw6WFPrBEDkFNykWu+g2dCbfpG9deQA0/tM4nSofNNBRDhRAbmrfah0jXLV+sbvhNu
         IR7Okq3H/ynZY8ZPTIfI6LcwupqSygtwi5Mlk3QEtglBOqyaxp6jq+BQF5xVn+AX5YDB
         /VqIxjLWZVFbuPfTtHYeUuP9eEji42sMlz0Z1l7ImGKALuKgMqz3WIthIabEDABzZYbO
         KjKmkyKmXrVQ84ET4NuGbqnmTZwU1jP75R+kURrRrdd4U6wrlC7gzMkeL6PW0/fg7wJs
         wxryDRvlVJcvtanTtoXuggX4gEWfL82nanFa+rmYva41rtz8Rb72+bWiwjsUGwHu1hiB
         odpQ==
X-Gm-Message-State: AB4q+uEQvar0KNs+jUmU72ZC0sBjZ5pFNunNlhMSux9SiTeAV/4SUBJh
	4z7CcKyZWfJl43m1gsjZMbwBMZuz7aVT6tRpNeMPyzvNYfmNAREMjAqd1UFXJ0iHYM8=
X-Gm-Gg: AZFdTZfVe+uF/Sh4HxDmT1oL+MR1b2KobREvKTL5iVtdhPXKwwEjNyLi8p/fDvlZlaW
	a1WX3LZ4S8/Z4P+GEp7v1z+07qUmC+feql3qwgcncySs8++kbE2KkgkAijNpxoMy0FeBvg+zzSs
	qmU782BJ5OSjv1GQbsQl/a07AE2pgbOsdNgMmh/twKYQ4DIFeBUJDtMBjePqOUfcncg3ZCsSag+
	BfEZ141+Gse9aVa3fAxEjDnO+N0kEwGwvzwELwCjVbuvCSSlt5V9lA83y3JgIrpzob7vU36iE2t
	I4rEGFb+MsPjicAsiN6LI+lbn8Mrc7ooD6AajOjYU109uq8w6h0Y1nggvH0TOhEXwMd5cLlVgBd
	DJLqt+5UfOkd8lPG9YGjHIoIv+u0DxoEe63fZ9H7ymXXJOMBGB1iKppH+sQqufgeGdwkzii0Xvm
	D81vwJvRoBZQ29GAql+gkLdRdWuQ/gzY7MZTeyv8p6EcrrOxxSf243W19ny3Jy1nJKR82nsePpA
	My+EE5kWeZlKNGupWzxT9UALivmNAoXRJyQZsbSs2y5/k9xBQ1ymdxtDuO5/T6ucA8lSfEhusZv
	HFntVZKSdlULADY7V9uS3xhrSk0QNzRXA0Pr1CsRfguzUOplQQAxBRNFzW17fMuOPkBSUXooNjW
	Nqo1wUex9MabbXwed81Vb9E104XzAp+Z2Ovhu1ufCKJHCpyZkYZdYceM6xtRI53qBkyhnGx7o+2
	At50k0FsgKl+S+pmmWDWDtpndfIyQESvRfNtbDRCJ67A+uyKkWAVatiarlBXxXFcMEwsai6Li6Y
	mi7I0YwsvJ6CM22QpbCCQh/
X-Received: by 2002:a17:90b:442d:b0:3b3:b632:7f1b with SMTP id 98e67ed59e1d1-3b8e9fe1ddemr6667474a91.12.1797291223667;
        Mon, 14 Dec 2026 15:33:43 -0800 (PST)
Received: from runnervm5g69j.ltim3s1bkl3uxk3xlqsa4yvwtc.xx.internal.cloudapp.net ([20.3.167.88])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm179325ad.29.2026.12.14.15.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:33:43 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v2 3/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Mon, 14 Dec 2026 23:33:42 +0000
Message-ID: <20261214-raid0-v2-3@ylh440104.gmail.com>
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

From: Gregory Price <gourry@gourry.net>

commit 078d1d8e688d75419abfedcae47eab8e42b991bb upstream.

syzbot reported a WARNING at mm/page_alloc.c:__alloc_frozen_pages_noprof()
triggered by create_strip_zones() in the RAID0 driver.

When raid_disks is large, the allocation size exceeds MAX_PAGE_ORDER (4MB
on x86), causing WARN_ON_ONCE_GFP(order > MAX_PAGE_ORDER).

Convert the strip_zone and devlist allocations from kzalloc/kzalloc_objs to
kvzalloc/kvzalloc_objs, which first attempts a contiguous allocation with
__GFP_NOWARN and then falls back to vmalloc for large sizes. Convert the
corresponding kfree calls to kvfree.

Both arrays are pure metadata lookup tables (arrays of pointers and zone
descriptors) accessed only via indexing, so they do not require physically
contiguous memory.

Reported-by: syzbot+924649752adf0d3ac9dd@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/69adaba8.a00a0220.b130.0005.GAE@google.co=
m/
Signed-off-by: Gregory Price <gourry@gourry.net>
Reviewed-by: Yu Kuai <yukuai@fnnas.com>
Reviewed-by: Li Nan <linan122@huawei.com>
Link: https://lore.kernel.org/linux-raid/20260308234202.3118119-1-gourry@gour=
ry.net/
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

