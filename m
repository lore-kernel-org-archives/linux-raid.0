Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733140;
	b=dZRTfC/RsT0K8eCS1ZxNcgxHDI2SojudJqnQFo7m1g4S4hzLZapydd3wIafNKn5AYEYK
	 nbs99CDP2L0eo8uZxamQJormaWddJRYwRRZWm2TfTsEZfcXDR+xQp8lxL5GpQvSDWLv4y
	 E2hL/Eg63L/d6K5eC9/vLTFm68ScNNFA18klNqp/DjwnPeBWErWnJD9+zykn/RmqVgt76
	 394X71NrkgX7XBKOFpwL+SO2oUgPTm1zumuKy626l3zsNtFXRVwyt7s3AEfGea8N+UMwR
	 9uAYT9nrZm7B/NPJm8/ieYs8SuazMw5XnTCVonrzd+hJoMB02629AW6IRONhONh6Lzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733140;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+UfSXBqO0ZLyR37UqS1i27hTrra5M9/GF4SYD/38y2c=;
	b=D3Tzl8MPcW8NeLP6GcBlJhAxdqz+QCNnW1BmjzPNYPvgBlZhMpeM6uOYbk5ixbEblsSZ
	 GecMOIkLXhfJZHgf6jZCXNhw0Tj2ZFjvSsC0YDsWzD0SpP1ECKhRxr1EWIm+mC7fKkIiT
	 UaY96Fz6EwyHGiPpQgt53fpINgdTyvBn/zhmUvgWM1BiERajeveeEABnT+54cLTZEHw6i
	 9abSaZA7ytjwoi9NA0omxl9b3IgXFh5fGKYYdYvhu07PgR/SAnKXUVLNCWFFiYsr+x9lt
	 /ValyN8cF/fEjUphLBI19v5XbZTA5mzoDF/9nuR5jpqTr+DxEc/JP/aedb09Wk1Y2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Y+xk/o7/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D12AB606A332;
	Sun, 20 Dec 2026 02:19:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y+xk/o7/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D29531F000D9;
	Sun, 20 Dec 2026 02:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733140;
	bh=+UfSXBqO0ZLyR37UqS1i27hTrra5M9/GF4SYD/38y2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y+xk/o7/u2Uc/8McCqdVbtFNaQTVZiWhFV8bS6h4ebFiRZV9xndnSaWTOFFGsyo/X
	 FF5eaK07DMXi7NSnm20/sePuyycrWalQDKbO+VGjiRJF1mn2uIYgJHCCuyM3aLuNge
	 NgS0luccPQZdFBpLzAtvMEdfAGnCDGiKwnvE9o39WXbv6bNuWJrS/Weuike7PGiPDa
	 BsF4WQsY85xMAPqcnolgZr9mZHSIvAxgi9/NQVmAOaGttZwZwLwYi4QEx7FTRumUpl
	 06bW5VPeWVPY6p/aHgULhOuL/7edMWJMFJBKOR+kCXi1dFpFiNTq/6draN/DpO66uu
	 PsmSlLQ0P8U3w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	linux-raid@vger.kernel.org,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Markus Elfring <Markus.Elfring@web.de>,
	Yang Luohan <ylh440104@gmail.com>
Subject: Re: [PATCH v3 0/4] md/raid0: backport device count and allocation fixes to 6.18.y and 6.12.y
Date: Sat, 19 Dec 2026 21:18:27 -0500
Message-ID: <2026-12-19-1-daily-reply-0014@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219-raid0-cover-v3@ylh440104.gmail.com>
References: <20261219-raid0-cover-v3@ylh440104.gmail.com>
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

On Sat, Dec 19, 2026 at 03:30:24AM +0000, Yang Luohan wrote:
> Changes since v2: moved the err = -ENOMEM assignment after the device
> count check so it is not overwritten immediately by the -EINVAL path,
> as suggested by Markus Elfring.

Two things before this can go in:

- Please keep cf5963d6781d ("md/raid0: validate device count before
  allocating devlist") as upstream has it, with 'err = -ENOMEM;' above
  the device count check, in 2/4 and 4/4. A stable backport should not
  differ from upstream there.

- 1/4 and 3/4 use kvcalloc() where upstream has kvzalloc_objs(), so they
  are adapted backports. Please put your own Signed-off-by back on them.

The commit messages, with upstream's full text and Link:, are fine as
they are in v3.

Could you send a v4?

-- 
Thanks,
Sasha
