Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833878;
	b=M3mNoix8hbQAFydns+p3vcJdBUebSFjXoM7agq41UF41wmNDJogZqUsijnKzUScvIau5
	 VF9/8cQWuIHlypcE0mAjPr3OLRRE8dy9AFJ/IU74dBQJNRAj563US7CGv6YYj5x7M4FJ+
	 0DexuSUGm9xLLkIhzMbTRjd4snV+jel7uMS04YpoBISXC+wXkqn0Y9CDaVdgskzxNKt0v
	 vxy9Zgbmu8QV6hQqjw8I/+FjrYzIgXvmSLzPkLc/zexKaCSSBNgyCHrCj8HBoP9x6n0DL
	 9EU6kvjqdFhdCCMhHH4L9mbKboI+BWssoJALKo6zokO2qcse1ejs/aIBPdCiFc8zqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
	b=hdc4g9JU6JNMTsqunUrlDs1V344ER6xbeHgozgGh2szbnqQqkrPOyY30SoFDeEJEdtCn
	 33+ThKQY2SQf5P5JkWK3gHZnBs7WCy0ldZ158c+Y5ogwplCUzBePEo1137vVGCrfuFmiK
	 PshyT6tQU0yHurPr8kE8PD1zDQ5U/ZEEVASnkkSGdzomFBjeZIoth9NKMan+JttIBgRG+
	 HuT+0JnN7rrItFZrN9QWTC3HiPgsyovsSbHWbpvXOUf/7Oeg9Z659vVkyNyxTRgz/DzJY
	 KT5XpWoHusxq3bFF+n5Ft9pCwaZpgQou9lQVhO8+HARnHgms1Hg5sHg3YSZFhssPkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUoynP8C;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD1A606A687
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD1A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUoynP8C
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so57395925e9.1
        for <linux-raid@vger.kernel.org>; Fri, 01 Jan 2027 12:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798833876; x=1799438676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
        b=tUoynP8CPqz/cUNQrfKarNMttRRty+Qwz2xv9rn3LC2HQZ97dK98bOC/0DPotKafIL
         CtASl/GxWAYC5zFRk2/LB5R1Ikpf/KKBXSAAQBZTxkTV9WPQyd3WoXw1nMeOlck/X648
         sOpBxh3QAkr+8a9WONW8oeuAkDIElxMLFlpcWZUubiCRgukMGMYzLLXcwlHKlE1uoZik
         8YstWhU0Kv3OvaBp5Ue0/W9A1KFMzzQC9qAF0C/XBy/A3ROszIAUCdJ2VOdpPGC4Csbr
         6WaSfcfrh1OKbWoWao9DRFfr4l/A4jC8TBbxX2tMO3rZvkhQJgwsWLw9ZBijYoZf3s6/
         RqkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833876; x=1799438676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
        b=DMznr4V+dAP89baphXm9MVAVy40xf1JBr86mD5IqkCdM3w73PAM6E6Ci/f0x5Hp5zj
         mXZcI5bPIA0bulc0wgIV8Tyo9VI3D9i2bFD3371ExK5PNoLa/HS/Z2QPf8d0APDe0VWE
         1KZGoa1qBb7nwGj2TyB8swVDFwncrvBn8g/VSI6qIVNoGFwjrib4Ioj6U3vPGhSlw9br
         Dg0yWFyfVmztfGJ9YA7e2F4hyc+oSx5Vj2iBdBpE39bbzqK4oqbEu5MKOeY4EyP0SrAY
         Y0Uu8ZsDlZquvNRvbZIlv7d1f2HL3Hc5u2KUSEiXmPha0ds1YZXIYuXKjOnpD4baoLWv
         aBzw==
X-Forwarded-Encrypted: i=1; AL+hErFV49kHLgMb5EMGTtUY2WJltqYeqtstVp4BUs2IhiNOYynLbDrKSMXdNO3mX3Pvo26h/7UGE4+pQ5Ku@vger.kernel.org
X-Gm-Message-State: AB4q+uFqrxpgYvf/thJyN+IXpnZBILR1N54tb7SlcVQ6KT6UIBha2+so
	zdU0AxQzf6aCppyy30Is/n/3Qy8EhPkBHt2PaQosBpW5q/PMf6gPcBfJ8voZSY+69w==
X-Gm-Gg: AZFdTZcPd4QCEiWHL03tekQiflfzSiaph8AzPlupSM3g3aqlf4tfc1aYMGHmbMwnLRM
	F+HJAPRo559N7acMxyW/y49kojwBa+n4MGOMhzgvpfa5vphrARhzzAwJFokJcyx1GPiqHPYWA9X
	/WSTVZcrJHSgPECgbFitIkEtUBk0a73ls2xJKcbCDanIT7aZO8nd+YRxqTA1MJB76j8eQXvBulC
	LbouC86fX0cyLxH5ef5t2G7ip9Ua1oQjvGXz9crBHq4w6EUhlQhJhZuRJjHUsf6ZfwYqP3pUye6
	tpONL7klU/ppGbUyXCiycdBQQeAXli4cO6Mvno80SQmtZx7e9s2PxQbjeKro32mNv5rPd1iinSN
	T4KoxiGODjN0KseWSJfE9W5V5396JmfWcGQZX4gi7VibHdBMyZ1NfZsKLG2pEdm83ED2RaM0TJq
	s2qFW737XhW71W8tWG12q7klwRA39+1WqBlfalo+7GXS4WJSI2x/mke2yqVoGBW6aPfsRENHaYT
	hpfNrPTfXog9hWsDomMtidEdKSls/fdTcfEhIpdvTS05YuY5TKkolfYxQQFx3eXMCycbO3l7cCF
	G9/MdXUne3N7PaqAuks5qUnySsgAu1Ny0zc5vMxXoO/coj01QNCIsLYzJqzu5uTSeFG+jxT1XPb
	ENVJUOtF2
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr492888225e9.7.1798833875997;
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
Received: from localhost ([2a01:e0a:1234:700:d3e9:f438:a583:5cbf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm135338925e9.1.2027.01.01.12.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
From: Theo Brigitte <theo.brigitte@gmail.com>
To: Coly Li <colyli@fygo.io>
Cc: linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	nvdimm@lists.linux.dev,
	Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Hannes Reinecke <hare@kernel.org>
Subject: Re: [PATCH v2 24/32] badblocks: return the actual number of bytes written by badblocks_show()
Date: Fri,  1 Jan 2027 21:02:45 +0100
Message-ID: <20270101200247.4102426-1-theo.brigitte@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101181141.463524-25-colyli@fygo.io>
References: <20270101181141.463524-25-colyli@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> When an output line does not fit in the remaining buffer space,
> snprintf() truncates the output but returns the length of the
> complete output line. Adding that length to len can make
> badblocks_show() return PAGE_SIZE or more even though the write
> stays within the buffer.
>
> For example, with six bytes left in a 4 KiB page, a ten-byte output
> line contributes only five bytes of text. badblocks_show() returns
> 4100 instead of 4095. Sysfs warns and clamps the count, while
> configfs rejects a null_blk badblocks read with -EIO in this case.
>
> Use scnprintf() to count the bytes actually written. Stop at
> PAGE_SIZE - 1 when only space for the terminating NUL remains.
> This preserves the existing truncation of the last output line.

I ran into the same problem while adding md bad block metrics to the
Prometheus node_exporter, which would read the bad_blocks file on every
scrape. Since commit f71cc65c01bd ("sysfs: upgrade OOB write by buggy
.show hook into WARNing"), a plain read of a long list panics a machine
that runs with panic_on_warn=1.

I tested this on top of 4282ca8931bb in a QEMU VM, with a RAID1 array on
two brd devices and up to 400 bad ranges added through sysfs:

  patches 1-23: with 400 ranges, reading bad_blocks triggers
                "OOB write or bad count 4108 at rdev_attr_show",
                and a panic with panic_on_warn=1
  patches 1-24: no warning and no panic with panic_on_warn=1
  patches 1-32: same as 1-24

The 4095 bytes that user space reads are the same with and without this
patch. Lists of 0, 1 and 300 ranges fit in the page and read the same
before and after. I did not test the other patches of the series
specifically.

The test was written and run with the help of an AI assistant (Claude
Code).

Tested-by: Theo Brigitte <theo.brigitte@gmail.com>
