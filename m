Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797651083;
	b=RFkCgePJJRiKWh97zHXZEzRi2/JaTmjT/uTfQ/QrVAUaOMqpzzBnZt8WQnyNDg3RQmID
	 Dw6iZJGXmZmTbqqTmbW2lUZ38bQiHaOeCAHIY6Uaa3QGutXVBn6O8lCJb4avOsF+waBUT
	 dUv7Zw5+DV9jzRZj4DtaOEVo9sjR4jjIpyhCEtbYr/Ix5yhk3aNQKwHuJce2uIOIbQnCo
	 PXcycbWFdqjXzJ9GCEoYzmEwtIcwhjGSx3vga9FD3D5nfVlEx/cF6CsuK49kMV/5+G0Jt
	 JzhTVGCn0W+Ze3xT0KJ4eiKlbnyYAyM7UFm0QIY8377sRVB0tAhWKleeyUNAWfyG95Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797651083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:In-Reply-To:References:To:Cc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PcsVD1AWzx/zUxx3UtDOMp9RuoUGhkziXqEaJwiup94=;
	b=y76X9PVohxsNJCWY5SkZalaJWiwTraIf2uopDGarUn5atRiQ2KGsWKIQ7k+lMPOjcwbP
	 1fPYQvFo3pft2guMKsLQtrJExHyCZcjdXkLF0V4qasaEjMGjq4BV0cfmqRw7qhrqo9Cm0
	 3UWJ1f7K3SCaxNcf0dN5oxZNtW646wFKozNN2xqn74fis4h1tzbOh0cp6z9ev0dVUVehw
	 u4FCMJ2BBp485oWJqy50Z1b4hRGCsrdXx6lN6WZI3boImiDdzs6k361HR8DFOez6eclhK
	 osH17LIETUmSWZoxjiAPtVnwjZ867mszk4kFrWNG2QhNSX3/K1809TWGwmSj0gfZOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="j/K53Hfq";
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77C1606A32F
	for <linux-raid@vger.kernel.org>; Sat, 19 Dec 2026 03:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C77C1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j/K53Hfq
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-923f5ac8741so25515596d6.0
        for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 19:31:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797651082; x=1798255882; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PcsVD1AWzx/zUxx3UtDOMp9RuoUGhkziXqEaJwiup94=;
        b=j/K53HfqSmLwfYg87rv/CiIr8gXHlg71uhs+3SOUYopKinvLhWmTISMaoAwIg2Bo8K
         cwMppVNnreCi5PinAt61nWAG10wOzuOKINAw1nWzRchwNkVvT7fojRtuzxxPfdXJ5yib
         TgQ2cCg+AlbQJpLlD7QdPaDBiOHq+VErIIH5owC+DcCNOec4j1kGfDKuTCNMv0nZRQBv
         XvXFiKCYF5LViAOBHl5GhkL6vFS7kQzF8GOtEE6MJw8ckP58G3vKSpJ8fp9irJYpYCDO
         g+6RP2QMsMWQUPvkdi26CiYZ0kqBOPLr059td9Iw+bokFaxqdPK4eNkgpmt/bl+SlVB8
         gpdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797651082; x=1798255882;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :references:in-reply-to:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PcsVD1AWzx/zUxx3UtDOMp9RuoUGhkziXqEaJwiup94=;
        b=hnXKGuV7571UAww8LNoTuDLEhIMNINVKVK3IyCN/Qje0q8qSMyJiHuZG2R6LYkZslQ
         hjagIdmCqrsgnY4WDheCLlqM2EgdWrrfh9a19A51GGW/5TFZwc1yXpz0Oth5fLe4KmTl
         6UbjSOiAwkfvaKER+X3llJ6/hVym6oADBxIKwV18HNx3OttfRLoNHhoF8BqAJp1qP+Uw
         ijuTKioCN2i/OaC8R/xunzLmDbt4P7uD+Vie71tE4Z1ND4amXx/lYwH+5bsUMqg+nWGW
         Wq/HEVpKLFhRriGQCOjgP+67lvgS8DLGK1GF9jlakFuWrl/7A1J+64eCeCVpgNfWgmwE
         4lKA==
X-Gm-Message-State: AB4q+uFqxUksE8P6DyQRbQhFvTvX4djYhhpx2E3AboEi2Z8+aRZrhF0+
	fKaZpc3k/hfwTEx7jevDzdJO3IrcypfQ4q+Ik+hfemk6r7LW1DeTCfak
X-Gm-Gg: AZFdTZfqchPLdN26uST64J6gGYiU11N+lAOwyBvLh036L8vm8b7ANJgWyCl8gshiyz1
	zKZNxft+TVUxuNz2fC+hhHwXj9IdCXboOg6yxssm/48pgjPWfcZtNaGQtOj3K1TRLnqnOEERISt
	NQibVIqsp/kCSujNjAdr2QnM32iDOCyTTBQBp/JT6kltJEyznThgpRTirQydmoYRSzdzQmvkYff
	xs1A9Xf0sLOt3/akUrDji5hjdbZ5S0ZKGKdupqArIBAzOE/xxfXID3bWWnAEk/N/T5KGBN79CB2
	GInhHMGtX+SS+lecn8LDsEFwZY4yJ3iIgO4naFwJ6zQRKjRXUfs5Lnsn9XibEfbW5zm9X6kkj1e
	TK2EYn5ZKotXVJvRqkxVwDGqIiP3SwnZoF/gvg/iDlxLkd2dlZzkZVDvf6TV3raB0ML4B8l5PAh
	Vx3pwWfTnlzXLhY4+T6sz7BXoZapjvwVjVWM7xq1aKts0ThM9TLCF29bzgNJIp6to2g12E8aPZ4
	MKmDPEUjdXrVVA+Geel8CNGBeKKyFONoSLc4Vh4fO04AVh4WoDa75FDCtuygZJUSDdEkB4vJywA
	mmLd6r0oHq1vHVywkYPodHae7k8os1XYQ1B8ISV7Cg4IYrdK0XVsY7B9z9H6lcWD+eWClyUMWVM
	24+uBY5w5CNyaeehbRvdFenyZUtoAsvDzJO9dHyMD4FdGWbS28cpXbXY3/CTsdb70DU8pIcTjbA
	vWicRWcFCWFiGY7xW+fp42JA4y8pR1E1SLjZk+q8nwPJ3mP+ImRci2xgtlxlzfpcBXoz68KUv1x
	CDPB5UBQBJa7CNjRN+R7Fjtww==
X-Received: by 2002:ad4:5ce6:0:b0:923:d255:508f with SMTP id 6a1803df08f44-9246eb9ff03mr10759086d6.27.1797651081722;
        Fri, 18 Dec 2026 19:31:21 -0800 (PST)
Received: from runnervmee2he.u5fusulrtfje5kgo0t0kndhe3d.cx.internal.cloudapp.net ([20.81.142.51])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f76csm3673406d6.28.2026.12.18.19.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 19:31:21 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v3 1/4] md/raid0: use kvzalloc/kvfree for strip_zone and
 devlist allocations
Date: Sat, 19 Dec 2026 03:31:21 +0000
Message-ID: <20261219-raid0-v3-1@ylh440104.gmail.com>
In-Reply-To: <20261219-raid0-cover-v3@ylh440104.gmail.com>
References: <20261219-raid0-cover-v3@ylh440104.gmail.com>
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

