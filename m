Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789680;
	b=IVi3xL5SYvvRuP7Z9ijxhpqKRMDfHMHHSfljcQ1MI8TKcsfO+xIVLzlt3+Br7gQDFXwt
	 9om2kTaicpLPeQF5G+P9zKT52ZWy2+NgajsHv7k4p/WzeRCemDYgyPWuo06c8h3CdTEaI
	 uaJ3nzXSXXEy+QwiR0wCBSM9JcxzSKhsGhpuQjPZZ/ipMI0l+zDQoOe4SapXE2MWLSJyt
	 WE4I3k2lerL4b9zo2JPc0hnIEjJHGUlNkQZYNdskn5ePi4H870Zk8dFw+FD3IkHr5ySEZ
	 Qs8jPmIBj2XeMXxvfn6FcaKJxTHRE8RXRsGR18tJlsD3oZw/9xAItMuRssRrROfCugA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
	b=CJPoSmZkYcctoe+DvZIZLYXiixkgpNkrE/tgj/cG7Dl8wa2aH0GOr3MBEMTnNYLuFIeI
	 3XCWvyJnppSNQc7W3W9rxf6i7GA9MgMstHPMd5jBQuBnRNlMc9AoGsJjIfS3LYVrLqeXt
	 9HmQTjr9mjSzpiwggBRtaeKZ3OanWImnaWizPBkXj9ziaSIxqsywTWJzkXvmmTjBm4/Hw
	 GDdFABAMmi/j+urKyr96uqUG/Lk0Jm+gFtSfYkDnySh1BFsDSjh7b6G+k+NVVen2cZgrc
	 OPBsTxLV3fJ9gGzyKXnhtvnG+iGLX+zGubXBmwxU2JOy+sVpJ42ZvIsgSksmpySA1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdeTVsI8;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2ADF606A31D
	for <linux-raid@vger.kernel.org>; Wed,  9 Dec 2026 04:14:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2ADF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZdeTVsI8
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfe501002eso356477b3a.0
        for <linux-raid@vger.kernel.org>; Tue, 08 Dec 2026 20:14:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796789679; x=1797394479; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
        b=ZdeTVsI8RY97WdzP/UHQQV0qmYYOQYWp7YOprrsoGaaiIRxc3FxDOznzjHZq0FIMAr
         ZO7jIyukZ5NriKwRUH/77lSuwbDDtMlIe34N9bXyqNWThiCsy1uC7i58Frac20McFYyu
         CMKtkQZPCAYsgPHPPmmyOcnHQvn9oOxy2UqFrwkHrJubMgaTmx+VDfZivhEBzgqaVUu+
         UtwF9FwqrVgQ5ZvBDgA4VJenl41GzfSHuHjXDfr6objQmM1VQqJvem8EMyHldCaVr+nd
         cda28Ne0rs2uaFJCzbqMZw5ewNJAuU4N+89A19oml383olmHmmlI/6/k3XLIKcFeu1OC
         jIYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789679; x=1797394479;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sUYLrElNuE/8i6/NNdq9ZuhoRQoWcIYKFou5C+XztPQ=;
        b=1vwAUhip9XFbrIadc/71kLDH2oaBAuyUFVO5KwZcsp5NjvzxdYQtsl1E8h0PQUgssh
         bZFWuIg303m5m4SvZ9v2pxuoPGZso8eIYmUgQR2zlSmwY6xilnikKaub1eVgt7p2E2tW
         ZXU7awswX/1FUKBstuqs3z7MrtWweUpPWGEiLNYflyMirXhLeLWnv6n7Vwffbow1QqI+
         02Dud5CriYhBb7mWOjQj2EyiDRnKzU+gTP/9ueSlu/P72ErfsOFPClafoqcRFB/g5OxF
         NvgJV03y1jrqSMLylimH7LL3j2tLt8sVlVE44qsgj8WUmcD6uMT3+5akTAQL9uZl8Aoc
         xbBA==
X-Forwarded-Encrypted: i=1; AL+hErFjpNVRcGO13rmYm8AJn+tdFI6pxwRQddXab7Suc0K3La0q5L7f01yPMpC0OOkPAF6EDxJN18Un48xW@vger.kernel.org
X-Gm-Message-State: AB4q+uHdElMXIezu/3oGjOEFJLZi4ukd7z2aylxjyYMqYNPrHbYa6ceu
	YDRBWn9ifc7CmhtMvU0h2GRlHLto9nh7DR9YQxkruvXkrMXG6QPQwD91
X-Gm-Gg: AZFdTZfZIQ4iLjdHayozXXt1KyZB7IwXDp90tNBPVG8fpFzxibG0UBrzV27C6VXPqPy
	u/4hx7m/r6LrTDUlE9AwBp5+f+nFkrIC7D8tVIPRshSGeWJGmlaDkbugscCThAZI5PfzAfw9VdF
	rsVfqtn6C8aX1XPBnFEO5pGj6R7pWc4gjHxnGWK/eoy+lw2LFWVkoY1urViGMSpP3hP3OSA4DdA
	O4HGKPZ2bacdg7byZnJKP+iTNhgYePPyd5DeU0qpwS8Fwzv5Xq84Qpwl3BRBgsl/FYByeDgBvUI
	7I8be6j9Z8h1viDOKILtAwDMC1mlLlRph3yYzJSBtnOvL1I3XnmK3YKO9ySdBvH6lwrQv0VCcWx
	ubpGolBvZ7H1i+JrunmNq6vb+QizlJT/RicLlvN5eDYeRs1vyv+qb9YDsxzzIRBLyq0HGWVSR6o
	mVwhuTIk2reEDkZUvCdyfxbSppEjwR9MlXSBYW5quz1nEKtBUhlJpf3qqYfyZ7HLttEfyg8jOlI
	EYHZgsTSGcQUQl/XH658jl6kwsEXYth36FKGjg5nu55gtt8jyuFasvMOCiUFh8ERaFUOrbwQY8r
	EBYquvv9lJf7uRNdtqFGLXufn3SOPbtqmJIb3+rOfaCojrzeal65D6SgP+wz+8apwiRk5A==
X-Received: by 2002:a05:6a00:21cb:b0:89e:b291:89c1 with SMTP id d2e1a72fcca58-8e4fe62a338mr2046858b3a.53.1796789678974;
        Tue, 08 Dec 2026 20:14:38 -0800 (PST)
Received: from eric-N-A (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fbf8cf25sm807604b3a.33.2026.12.08.20.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:14:38 -0800 (PST)
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Eric Hagberg <ehagberg@janestreet.com>
Cc: Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Xiao Ni <xiao@kernel.org>,
	Jason Chu <jaschu@janestreet.com>,
	linux-raid@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [PATCH RESEND 0/3] md/raid10: fix old data left by skipped and interrupted sync
Date: Wed,  9 Dec 2026 12:14:00 +0800
Message-ID: <20261209041400.1839664-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204174621.3475573-1-ehagberg@janestreet.com>
References: <20261130193139.1401044-1-ehagberg@janestreet.com> <20261204174621.3475573-1-ehagberg@janestreet.com>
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

You asked for a check, so here is an independent run, including ARM32.
I ran your script unchanged on v7.4-rc6 without and with the three
patches, in QEMU (TCG, 2 CPUs) on x86_64 (q35) and on ARM32
(ast2600-evb, Cortex-A7), with mdadm 4.2 and a busybox userspace, loop
devices on tmpfs.

                          x86_64          ARM32
                          base   +1,2,3   base   +1,2,3
  far-recovery            PASS   PASS     PASS   PASS
  recovery-small-chunk    FAIL   PASS     FAIL   PASS
  recovery-abort-far      FAIL   PASS     FAIL   PASS
  recovery-abort-offset   FAIL   PASS     FAIL   PASS
  resync-abort            FAIL   PASS     -      -

The verdicts match your v7.4-rc5 column, and the failure counts on base
are the same on both architectures (small-chunk 8/8, abort-far 2/2,
abort-offset 1/6, as the script prints them: stale regions or copies
found / checked). resync-abort was not run on ARM32 (no dmsetup in
that initramfs). One run per cell, no KASAN or lockdep.

On your first question, one data point for raid1: I added a raid1
version of recovery-abort-far (two members, 256 KiB bitmap chunks,
64 KiB written at the start and at the end of chunk 0 while one member
was removed, then the member re-added; recovery paused at sync_max=256
sectors, mid-chunk, frozen there as in your test, and restarted; the
kernel logged "md: md127: recover interrupted." and later "recover
done."). It passes on base and with the series on both architectures,
one run each. A control run on base (x86_64 and ARM32, once each) that
is frozen at the pause and not restarted finds the end-of-chunk block
still old on the re-added member, so the test does see stale copies;
after the restart it is current. This is one scenario only, and I did
not test raid5. I can send the test if it is useful.

Tested-by: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com> # x86_64 and ARM32 QEMU; resync-abort not run on ARM32

-- 
This reply was prepared with the help of an AI coding assistant
(Claude); I reviewed it.
