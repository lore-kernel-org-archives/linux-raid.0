Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291048;
	b=OYP95FZGlEvXIzzlPGvfevUArOkcDzE6a3cF4rPrEOaH07jPhqat2Kf01iXAyOF4bVJK
	 j3Dpt4eGV24cPSfXDga1iNP08P+dfw4Vi8+UxB2w6f0B8wUvA+SHRBAt/ydJzjSSQx+SW
	 Kxs4DSxRQMBQzf+AAFORD6TR9y09lZZM1nM5lkf9NQnPEpJNm4izaUxiWUxu4A8fMape0
	 EGObuwWsQJG8RMLxcx4OJdzNdkjZppIBMNjkhflydi4BNIMSVYYth9QfJCtZXrKGYd1RA
	 f7iRXXtnY9bCp/kGyWKBldbU7qrZUpDrX1pnS346R8VMOGKiMUSoTCmUfd25NQXMf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-ID:To:Cc:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=PMABJkznZckiRVEEn712K3SnnU3canUp8OiZh6W/wR4=;
	b=49GMBSpci0hC6BkpXPiEuv103BqOEJxtzXw0HfEgGhzQ5IJItl2Bkh2Wz4yltCmeHWmN
	 HeHuYTzGVwGwDI6qiU72o0DwTgXWY6gc1sZ0yUxEA8vCGifNLwacHL711vR8HCHUOu1ZT
	 9JuhMof6QBNU7x1TdB5wEEOrC4Jf5NSBH60aPjrGiZ5TPztAQLnaupcEpBi2dOdmPpYaW
	 oM43IVbn7ncaH01LVmM2/ZrZvhZDSHbIaerCAvDH3bQFuBQwJzPWi1W5E0Sc4KUeNL3qg
	 fLrIzCxUpxogwpAYNJ4ITemZlvU0AYhsU8nHDnJsMTrbcphan8Aeu8GUQfsq4JrYgkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="IEuN/D8H";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61BFB606A31F
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 23:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61BFB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IEuN/D8H
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso118414eaf.1
        for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 15:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797291047; x=1797895847; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PMABJkznZckiRVEEn712K3SnnU3canUp8OiZh6W/wR4=;
        b=IEuN/D8HQE/mEuZlBFiI3HbUvI1dRCTOxed7XzQSGtWsOFI4Qw0PpzFtTzS9WWA3Jg
         16oTt1/S9iyhk2BypQQkFK04rYeuzV91oai7lYjQbnSwFO6saUnOeEa7cR/AzDi4m2v4
         GvBThl0eSJOYl4/nhSBYtx5iWhKtU3JYo0v4oBfZbS4MTQ1DyunI9Jc5g2RZHZY3/m0S
         YOs+fMzk9M3XFcbb9iGO2+ZK8wv7KNCMsfF3ieW4mS2ARB2U9C7qsJOd1WaV8KAyBRqf
         eyqYXIl80Hm2RYO6bGP21ytwMr6An3EccVgwqGV4eeryq+kZ9kBritF3wKZcyYbeMUgI
         aYDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291047; x=1797895847;
        h=mime-version:content-transfer-encoding:content-type:cc:to
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PMABJkznZckiRVEEn712K3SnnU3canUp8OiZh6W/wR4=;
        b=xtSVUTxrv8vofbyF8XQ9JO6tgIeks774AgBYoUMYzUYYwA0UJYvhvd35tSSFsQptzp
         TmxVsVxiJV1VO4XCdvrzJoNjGVbtMXQGY6EIN8SajY4C/RtirYsD6d8JP2SdUMcT6ptS
         /2HzgaLgO5H8FfqRP+xC9vJromRXlJg/pZntVqO59Pitlmg4C7mDUYEs1uXNGz7N9vKv
         nafqPWYKuqzDfNK+pFJ95bsapkL6UIklFygZ0XHkiTjJwFJPraIuNx7x9aArkZ5Tordg
         hOlDLWizphGCDaslEd8b1sFRCe6yhUhqCikgiarxf3543/OkxeHOBdZDhDJWGBibjCWG
         6Thg==
X-Gm-Message-State: APuU4Z+Nlp0iroUsbS76707YxgIRWU8NqA8ta5ElbbATXI6nwRQkU25t
	r5PqiHHmfh8a/gaGZ/A+sgWsP6Wxxi7nYflaXZC8eeOI6Q7krJyzgYk9UdeasNq5In0=
X-Gm-Gg: AZFdTZfNqvDd5y9rcSQITkOkpyAz2WwtTaTonF74RMvQd7nrLnhKX+Vtc2GLJc6WxKp
	O7prVk5OEAauoiG9se4h3tEOWzcAg8w3emh9oNVY5yWT6J4I2wstU9H2Vu/x0eofzyn1u56npCJ
	ujuqyjSQw4om9fHKVPbfU7II1CEIw3eaKLuUg7a8ghbw6Ct8cyDjWkwGuwnfL6RNJmYKjMB9pB7
	D3z3X/j8nu0XkSITLTCa5uoeSK05GkMX02D31AJfOqfibgKXauqZ1uhjgzOHTC/agBcWE3wAo35
	V2XnZtdUkTcXZw6kyujcci/i7g0oLkuq6/UkPmRrnTdQsSHIYEZ8g5zR1z+1eZm1lQrAXIhlCg2
	QaMDvQCz14f+FVXEcVuEOU3e4J6z9PAVCk/WMgoM+BFkiN/jpXfnCmO94j6XqIAdgc9cMNEHNaI
	h24tiTziS7IBsnylxn02ajym93eiwgWjtWVm9FYRszDFUC/Q2RsXMJp5HCVsjh9ily91kbIxShB
	pETZ/CD4HGuC6WS1Y14x6kQI/Ti8F42Vmhi8LaxQ4Y6lEFX4vMPnQ7TbtyHNOxiamjDhSHiG/MW
	gUPL2ZDozpxFXGkvgZPtvrRiphIIh61K45nWApBryGm+jHIFVPTRRdOOr3eM8yhOdK7ZiNbpUg4
	+3DOhPsGOGUg4pTL4ySBhbxfpeyl4TvbBdgQUhyZCgg9NFCXipbGZtjZRNwO1SWfSUhaGHKhtAx
	fL27/St92IVTx2r4rsF32DBKCObSJtXehZLEZYAXB6dz19vXDc9JNTor2qxkmVdnX2L6M5wkY/X
	WmD8zc=
X-Received: by 2002:a4a:e906:0:b0:71a:d76b:fb2f with SMTP id 006d021491bc7-71df9eb966bmr262927eaf.9.1797291047175;
        Mon, 14 Dec 2026 15:30:47 -0800 (PST)
Received: from runnervm5g69j.npzxs5s3xlbexc54gj4s3jfice.jx.internal.cloudapp.net ([52.248.46.161])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961473cfsm250311a34.8.2026.12.14.15.30.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 15:30:46 -0800 (PST)
From: Yang Luohan <ylh440104@gmail.com>
Subject: [PATCH v2 0/4] md/raid0: backport device count and allocation fixes
 to 6.18.y and 6.12.y
Date: Mon, 14 Dec 2026 23:30:46 +0000
Message-ID: <20261214-raid0-cover-v2@ylh440104.gmail.com>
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

Both 6.18.y and 6.12.y carry the same two problems in create_strip_zones():

  - the strip_zone and devlist allocations use the kzalloc family, so a
    large raid_disks can request an allocation order above MAX_PAGE_ORDER
    and trip WARN_ON_ONCE_GFP() in __alloc_pages_noprof();
  - the device count validation runs after those allocations, so an
    invalid raid_disks reaches the allocator before it is rejected.

Neither tree has these commits:

  078d1d8e688d md/raid0: use kvzalloc/kvfree for strip_zone and devlist alloc=
ations
  cf5963d6781d md/raid0: validate device count before allocating devlist

This series backports both, first to 6.18.y and then to 6.12.y.  The
6.18.y patches apply on v6.18.1, the 6.12.y patches on v6.12.118.

Changes since v1: 1/4 and 3/4 now carry the full upstream commit message
of 078d1d8e688d, including its Link: trailer, instead of a shortened
version.
