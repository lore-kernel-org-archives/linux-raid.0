Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757473;
	b=4RAOqWqVtpBd5fajbeZdr3fdG5rG0grLnK9Wkf3ax9tf8RZHpbxFp42kdfz9iT5LBRqv
	 vi2ITel0GN3j6H0Tr1mK9HQGfpx3Qi4wTG1/rW08Adn6hRLpWXi5T8G+EGTSQgUSY7dTh
	 N2Xr593PA8Qn//5Vx0PrKdrr5LrRV+JImDTxhC/XHeuX8LhGxfWd8pDNBod9f3RuEiFbi
	 //CDcI16PW0q3XzlsSaz2IxBR+Sk2wSyQNAF38BPaJ9QnJi9kID9kZ90jZ/BA3/FxjaQZ
	 BwP5fGbJbUDS2lHMCXuUNwAlaVu1Q9TV0P3QzVdhOjwF8w1kGPoHp3+CEytMSaWGn0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=NPlqDS23bpmBVck42Ls/2uP71xoJGpve92azWAlLLO4=;
	b=B3v0c21AEEoTIrtlU3VT16vCLc3n9Qlzr4H/Z6VgN5yrZ8lH70V0KowqesdEy2vHIZr+
	 ydLdTn0i5guKw4kSCBA1c6mtnYbyk/JRTKxyvB+9Snr+Ad8WK7iRUj244SSDY/CM4gfo5
	 Odq2HQqPx+0dO8dYCITDVHL9hNf69O8S3LnHzXFYb+0IUzJPlrPsuhlHOyzSa3s02M29A
	 kLva8kN5bvH9bfPqC4Jwa7DoilGFbmQSLSafXH4+bLuRaK+mSjsBhow068Zo14pfc+PNY
	 f5uXLHXkxXxp4Jlb/NPahqtb49cifeNhR+GiydHehm8pHgU5STAibvgP+Ws4+3JCAOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzzi2XNU;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE05606A31A
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 09:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nzzi2XNU
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab585c86aso197055eec.0
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 01:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797757473; x=1798362273; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NPlqDS23bpmBVck42Ls/2uP71xoJGpve92azWAlLLO4=;
        b=nzzi2XNUhlKfibUFD73ZADYU0tbZCC2WcAcDcltb4l04XOpfvCNCQIVShMrueJ2/ek
         K0y/i1HDjuPEfawE0GPHJp91nKBd894jD7o8Wllj/y7spKe2UYJGJwdbIeOg613uK9q0
         gNAdp2aS/2oa0WGX77dIWeGoLjj4gXswVFruc51T47847wyfRTu+8H2q6mRE3V1v79Yx
         hGPfyyW43I7DoxWQc+1wS3dcN8yGMCg6HuKDN+oqUNJaMXYNnAS93myUouHsrJ2RgbQz
         d0oMszEV+61Bw/WvpM63NIzsfj0tqsAG13fQtmb1dbHbcHGHLsaH6cEpN29rGgA+jRH3
         UwYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797757473; x=1798362273;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NPlqDS23bpmBVck42Ls/2uP71xoJGpve92azWAlLLO4=;
        b=Eh60jBB0n77WF8dM91nqj0WqfnugZN4VbwkhEw4lVrZTLU+gHwLyT+asPEKEmWHZzM
         Z01XXJzNDd1FIhzWIMPQ+h8UYXS76MSkUg7garQGd0VK43q8lr8xf6RV5WcUgutusu/o
         /y8vCr6i+QY+M3F0ZM/Op7NOKyHYh9GzUXqtXf3ynguWqihnD2jqv2LQP28eSH3uTzp3
         1nuc1/b8EKBDMTbTrbc9b9JRyUGeDOCCbti1x+vjWkVorZZHE/5/TLTjmXSIZ2tJtDGz
         C/ql3U1Ev0Ru+jrrLciUhvQeA7v0wEjFfdBEHqejVlnh3MuGXhM9V8WbYarnmuyp7arb
         4eqQ==
X-Gm-Message-State: AB4q+uHhMcTldVHwe0YQDSO+RqOnG4DY+QTv4PKDoO/nkyPVeWr9auQs
	rMtK8cBBT9X5JhiHp6y+ZCLuoSRZIu8QPWGxu67KeIA4TA+u63aKAE4D
X-Gm-Gg: AZFdTZd/45e9OV1733paRtJYftTClU5OXb2CJw9pw1LvKovflBFBKeu2ml9iJ98naTd
	aRqISr2C7FlLGgy59aGNAlRAz9R/W2IiESEZoSPldU+9C1UITN1LX5eegJ75Uct54kKbHhxLXPg
	1b5eMvyXEvfo2+7aoGtAbtU2RXVgA+H4zzv2/HY9pBF/tdd+LmDnRsZnANKtDy/Z75lP3VyKLEu
	BoEIn4pfuSQqjIuAWvFYFy6FAZLLOAMhlQjYtmpgCAQh24RA/UPP1wit0hCA7EI6gxfPaUGH5oy
	byJCeUZifYX7GWiUwMLd8zDMQuK+oJ58dgJKZhQg5lygEiRve5mePgTH8j2zCc+P67nrGQjQ/8f
	1cSHe6OTaPmjPYiJQPtXkfO7fKHbdO3wvsv3XSJUVwSXaT9+OCOUbqC/0u6SIp9tTwX4Pw9zdEC
	ulKO1NbElWgCEYwPoYZG6aiB096DFSit+5HTg3NZpVx10+yW2LPzR4UbHMFDloKm91uHex4IT0F
	UNC1CqkX7KYbYxlJqA1pHbJi8jYimNvPklIDMV7WAEmGG6cP++XJb9bTakPC9Us3ehPBm6zp3bo
	VLP6J8j47rGRkr1IGTmOb7Z/2cgofbNQXBTpDV1efwXD2BXiaqRqTH+4dNr5XEyuc4wY9E7lL8T
	ZHOXIK4IM750ZRan44X+VNzPbVY0OB264ZaGalGbUrKUbV9IZoo/iSnqDDHPfkA/NXyE4hs/WnQ
	cuht9DyHe9owKU4HuUuZQzV98cWEuOQuSaWxRp9WbbD71JPpiRw9TeR1Kr0TgL7JNS69+/2LwnP
	03v1+7v45eCLIwefzgeKqGLTuY=
X-Received: by 2002:a05:7300:4315:b0:38a:7bc2:f802 with SMTP id 5a478bee46e88-38a9a38f356mr5729668eec.21.1797757472540;
        Sun, 20 Dec 2026 01:04:32 -0800 (PST)
Received: from runnervmee2he.wvulikr3bsmurkkkxzgwhjvena.yx.internal.cloudapp.net ([128.24.160.226])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm16980183eec.24.2026.12.20.01.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 01:04:32 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v4 0/4] md/raid0: backport device count and allocation fixes
 to 6.18.y and 6.12.y
Date: Sun, 20 Dec 2026 09:04:31 +0000
Message-ID: <20261220-raid0-cover-v4@ylh440104.gmail.com>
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

This series backports the following two upstream fixes to 6.18.y and 6.12.y:

 - 078d1d8e688d ("md/raid0: use kvzalloc/kvfree for strip_zone and devlist al=
locations")
 - cf5963d6781d ("md/raid0: validate device count before allocating devlist")

The 6.18.y patches apply on v6.18.1 and the 6.12.y patches on v6.12.118.

Changes in v4:
 - 2/4 and 4/4: keep the upstream order, i.e. leave "err =3D -ENOMEM;" before
   the device count check, as upstream cf5963d6781d has it
 - 1/4 and 3/4: add my Signed-off-by as these are adapted backports
   (kvcalloc() vs upstream's kvzalloc_objs())

Changes in v3:
 - commit messages now carry the full upstream text with the Link: tags

Changes in v2:
 - ...

Thanks,
Yang Luohan
