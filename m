Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769614;
	b=zjuR8mbLyusunL79XSbmp8dLfiKc78wBnAVhCzjQBDNHPWVnRjbS8RP8MJe1Lp+0yNky
	 oJmJIvsEb8qxfs3q6MLzWlX2EEpZiUbpgYuccg0POA1dWdxWjql7drRrNf5DUFwrN8VOu
	 AHslIWuPO8ESi9Okdh6/t8v3r6KdPP7gbyN62p66JvikyZ5moH4nCuRzlXUuYbHWn1zmP
	 n3e3kuE+TjuDGUjj6dULRUMDkJraV6x5a+fDn6fQpaUys02A5EpkJUzqOy1TfsnArNKbH
	 dkeke8p6CiHH0pao5pBAfRZCPQZCQFthLYyV+P/6+wFc27MM1qXbkQ3keOwcBeCNvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769614;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CjmH27FUwNdy2v19t02RDUquYH9fidT+mNKd7RAO0KQ=;
	b=JBJ6GISua66bfWJMlc+2+llTuGPiT1T9mnBDRfgGemV4/TaVMgLO8/dnUHr1vfhDcBv5
	 455Cz7OEYTbXwTAzes9bGbWg/23SfHv2LNv5moz1VaKL6cdpfpTKr5tL6mAhgi/POure4
	 Lbw4VXwZaqh3w5wWsAt9f/HVJ44Y5BD3qzJgH9qzbdNt+YUkDwWBty8HJ4A78qkvO5l+/
	 lfcy18z7wSVcwl5OL07mlA2N4WpO0Wpd+N9BwKxD0S8ZL/2KUqypspVI1t1QI3NAsFYiW
	 ooRRR+sVzHqxclpgYX1Uek7PJ1+Itaq7l1o2VE+KfUlLKuejJiDseGL1gLqKAQMOTow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meshstor.io;
	spf=pass smtp.mailfrom=meshstor.io;
	dkim=pass header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=AwZU0cIK;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A786606A325
	for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 12:26:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A786606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meshstor.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meshstor.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meshstor.io header.i=@meshstor.io header.a=rsa-sha256 header.s=google header.b=AwZU0cIK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so89131f8f.1
        for <linux-raid@vger.kernel.org>; Sun, 20 Dec 2026 04:26:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=meshstor.io; s=google; t=1797769612; x=1798374412; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CjmH27FUwNdy2v19t02RDUquYH9fidT+mNKd7RAO0KQ=;
        b=AwZU0cIKgkwgZUv/7kqhXRYQaezIFBlDHVyyrFxFRY+CIeImYVb+IZXZ2hQ+mTf9Mo
         GD2bxaZ65T/9CeskU85BrP8mquPhLDlqn0XlvWRqCh8TAChplIaKFEMhDtFvOhQm9Wks
         AwBS0/CljeeDaJ5CTyHW7vnRgDORnhQk+1qbwo/kVwe4KTDUH9ZJO1Co1M8EMw1P3cAg
         qHlhFgtnI4N8QwYFrXi/wxTos748vrRVWLtfee2aSwYeHVC6aySFjM8Fc2WvnRc6LgUt
         5C7i9pdQ7E+ACNhU7Edp4oT4O4JGijANdaidLF5wtqLeJZlqVs0NKFp87+UK01WCz9Wx
         Z8dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769612; x=1798374412;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CjmH27FUwNdy2v19t02RDUquYH9fidT+mNKd7RAO0KQ=;
        b=v673y5SynaVZm423sdOASz/f69Cbxq4pDym1QwOwGulPpSy3mbcAUjtPI0LK7hiwyy
         Cm+r/Wm3nD/5Wn6Mxvfq2rOrhfYM5zpPpfeO5YRj7o2u3ahHpDIEzJCttLvvDP6R0uxe
         O8ruDGxN5R9qReyJTfd5W6fjud1cj0ZD7W+zpnwpe7+8Tln28bsBOzkVexCNneEHjFVg
         /wk0ykbg2QcmwFNoJQP3MHKQOH+kjjikKUA1f+qYAO+BVGFxjt5PWw9IsmbtwddQOdmC
         H9Fyv5z89KCq80yPajm9j3jZJ3CcOqPmllYE8dM4IhCV71468yQC1MFraX4mYxO8McEf
         /Ubw==
X-Forwarded-Encrypted: i=1; AL+hErHxXGmUoWubfAbHH3imv7Rx4aP5JJT4QZvVfcH5fWJnPzJ9Esor6dI+IU+2bKDQaFNXXRb0msnksWA9@vger.kernel.org
X-Gm-Message-State: AB4q+uFSRhAhtadN37JbhBl4m+va1GMQlpJDV32p81qA7pHcz6/ghMVb
	aAr/pewK1JZpxxHHUFuFwbmKiB31798YD0ttjW+7gPCVvz8/fpjtg3FCscCPzjIH5HMWsV9UH7b
	28ME=
X-Gm-Gg: AZFdTZcCRTNNDL8dI9N1B/7NYYNR9aIoSq1ltc3aWuW4/6ilPQ3NFEdJ5B0gZeXGq80
	lFVRhva6xCQ67PfXOEoiYV33/VTZIypO/4t65we637RxUHAdDLSemy39+JP4KZcsdccd80vlNok
	nvZP2U9Qa3NAS87ODLCIJaVLNhDpM79wWqpk82R8hZQXSEVTMOnpv3aAp8bmx8mMV8lguoNuFiG
	XR3LCB7Kn6YjZYKUBFvOf7q/n+nehlYIHDdybycdPx/tz6mRyS3IbckppLvhZ5DdPgR7x4/QZER
	2N+2SjjoG8dEBNPULaIlRefkw6+Lllny6nE0yxgeRglDLx4JvcqforhnpJiBh6AEmre7LMqrPLW
	snEhKC8efoNJxE8A5dP2CH3GnxDUN0JkrnVFBPY/YOUUT0AZCAuRkXx+EZZyWoAwjzA8aD2QBA2
	rqkvVxe1CfkmglbIHxsHaZL+PA9gSTfnyrtoy7EN7RGAZmm793jkhcELeHdA6T9/Pw37mpVNIhr
	WW8MLH3HpPc8SwPQuFXnhQBqdmcc2OvtzoXF0eCSJWt8wrAdcpfEjWOUrNjVgISNylZo5Mjhoqh
	M6Rs9Q3OOADnyKPey8ulQ/bAN35SnIqaCm9G444=
X-Received: by 2002:a05:6000:4312:b0:4ee:6f64:b391 with SMTP id ffacd0b85a97d-4eef7b51876mr7231096f8f.53.1797769612206;
        Sun, 20 Dec 2026 04:26:52 -0800 (PST)
Received: from ai-pc ([85.94.190.204])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419c5dsm10775456f8f.26.2026.12.20.04.26.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:26:51 -0800 (PST)
From: Mykola Marzhan <mykola@meshstor.io>
To: Yu Kuai <yukuai@fygo.io>
Cc: Song Liu <song@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] md/md-bitmap: merge the bitmap copies of all members on load
Date: Sun, 20 Dec 2026 13:26:38 +0100
Message-ID: <20261220122638.238303-1-mykola@meshstor.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <0e34eb48-efb0-46f4-8eb7-337e8ed72e3c@fygo.io>
References: <20261213193139.515148-1-mykola@meshstor.io> <0e34eb48-efb0-46f4-8eb7-337e8ed72e3c@fygo.io>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026/12/17 15:27, Yu Kuai wrote:
> There should already be a Blocked state that all writes will be
> blocked, I think it can be set together with faulty, and be cleared
> after sb update.

Blocked is already set together with Faulty, and new writes do wait for
it. The problem is a write that has passed that check before A fails:

  wait_blocked_rdev()               A is not blocked yet
  flush_bio_list()
    raid1_prepare_flush_writes()    bitmap write fails on A:
                                    md_error() sets Blocked and Faulty
    raid1_submit_write()            A: error, B: data is written
  the write completes
  power loss before the sb update

So one write is enough, no new write is needed after the failure.

Your idea works if flush_bio_list() checks Blocked again after the
bitmap flush. I'm sending v2 with that instead of merging the bitmaps.
It also fixes md-llbitmap, which has the same problem.

Thanks,
Mykola
