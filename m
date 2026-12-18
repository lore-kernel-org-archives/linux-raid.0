Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598383;
	b=Wivjle0nUmd6kD08NY0hPWZVk/xPscAC6kQR8Uz5amjmCVcEuD5f0+H65SE5I3BwJhMi
	 xV8F5HsesBNVBZAlbr2naDK9krNUJMaFlVc0Gt98H8ntcv5vLoZCAFuQT2RKz4qctsKjL
	 pt1q3tz+KehP1hB4mL73sT6s2yWYs7mGNGaTt23PloKAHXcY7Q04QY9m+0q1XTdkNLUZv
	 JOs676JjQiuK1tAtvUolxreMlIXNRoAykN1cDsWaPB1wtXzfwuOmizHowZRiDIU7nbB81
	 k63UpOFvRTefhAtjV95zCopddFOgG2gaDP9q/epjzLZGJB6bwhvV3xaNJKlykao9kNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cGXHzgERXqm3sxnHMl4IEUXCXm45x9Dd2EFepBVWg+4=;
	b=e6fqhCp+nF77qDnE7ye5DwmZsmTTZrQXBbRNM2zf5cMSk4n4G39Q4LYKkUKXSxUXcGQi
	 CbGQYwA82iPxt/0juZ05LR1y7sTMYXL2198rhRWV0tbUnl4TNCJrlmUTOdflIe5V5r76v
	 ZV3QJopQYEMLgT/LNvX878R/N1ycgRxpNruGqjz0ioISgbPRzyO7E0KrrUaV9D0kxMz2d
	 fGv7mXjr7QL1IYL74ew4YmpQqOT5zArSYZoHBAvmmYcwrQyZEnQiCfRXPtfyaaseDeRtl
	 wD7HRd+qNv6LMhN+uQgXJSJEcjdfPQqYCtDw4hptkg3dtQaQVLYk9gFLH2cRBlvN01A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPJTgVXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3811606A334;
	Fri, 18 Dec 2026 12:53:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPJTgVXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC4751F000D9;
	Fri, 18 Dec 2026 12:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598383;
	bh=cGXHzgERXqm3sxnHMl4IEUXCXm45x9Dd2EFepBVWg+4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dPJTgVXlO3c2lB9h2C4o+3h6UR2j/Xi+7VAnKyEvQ9I3+7iuog37Nxa5s9MnJYO0C
	 kTWk2dNEy7GW5ZQGGrbl4IzNZQ6reqJ3l7sFwvS3/NzTeGpNqCW/toa7yMKLmPF7+v
	 XcvPxSu7WspU0Rt0J1M7B9EeZx2V4i/falwdrPhK1RF2N5ehVh8gDEKOPFJYG1hEF/
	 oBhbbe5BXmv0CaeCDipvBt8yzMBt92inXlPqP3Yo2fr8lmgh6Sc1d9ouOQYKQ9VgYf
	 PU/3dXMzTjOCCk+SkuPz0W2CEbgxahbFI72e1KEWC624VTiIYfK3RP5l5CiwyjpDJg
	 +WiXMdEW2GRzg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org,
	linux-raid@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	Greg KH <gregkh@linuxfoundation.org>,
	yunye.zhao@linux.alibaba.com,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 6.6.y v2 00/19] md/dm-raid: fix reshape/suspend regressions
Date: Fri, 18 Dec 2026 07:52:19 -0500
Message-ID: <2026-12-17-1-daily-reply-0001@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
References: <cover.1797408897.git.yunye.zhao@linux.alibaba.com>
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

> v2, addressing Sasha's review:

Thanks for the v2. It still can't go into 6.6 as is:

- 01/19 drops the raid456 suspend/reshape deadlock protection of
  868bba54a3bc ("md/raid5: fix a deadlock in the case that reshape is
  interrupted"). Upstream could drop it only because 4717c0287522 ("md:
  remove old apis to suspend the array") removed every suspender that
  holds reconfig_mutex. 6.6 doesn't have it and still has the legacy
  mddev_suspend() callers (suspend_lo_store(), suspend_hi_store(),
  level_store(), ...).

- 06/19 makes md_start_sync() take reconfig_mutex, while 6.6's __md_stop()
  still runs flush_workqueue(md_misc_wq) under reconfig_mutex on the
  dm-raid raid_dtr() path: an AB-BA deadlock. Mainline fixed that with
  db29d79b34d9 ("dm-raid: delay flushing event_work() after
  reconfig_mutex is released"), which is neither on 6.6 nor in the series.

- 14/19 makes raid5_make_request() return false (STRIPE_WAIT_RESHAPE) for
  native md as well. On 6.6, md_submit_flush_data() calls make_request
  directly and answers false with WARN_ON_ONCE() and bio_io_error(), so a
  PREFLUSH write that crosses the reshape window gets EIO. Mainline
  removed that path in b75197e86e6d ("md: Remove flush handling"), which
  6.6 lacks.

- 18/19 only narrows the md_write_start() false return that goes back to
  dm during a flushing dm suspend; it doesn't remove it.

- As asked on v1: an md or dm maintainer's ack on the 6.6 adaptations
  (Yu Kuai, Xiao Ni or Benjamin Marzinski), and the 19/19 bi_status fix
  in 6.18.y and 6.12.y before 6.6. I've asked for an md ack on your
  6.18.y/6.12.y postings of it.

Could you send a v3?

-- 
Thanks,
Sasha
