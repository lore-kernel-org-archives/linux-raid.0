Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798431720;
	b=ZD7EnLmhx4yyrrHT4XZnxNyvL/5PdHvQDUT7BSljy22VRUOWgGhgpMzNFK0J4j2EpDml
	 OMDRpXSOIzicULsx2usXo8lC1S5uHoj5agTrGvcqkOcoxOXpUD+JeeEloPkyM2Nlgvyzm
	 n6ETXk0uGGwC0vo/LE7RAMxvLCEkTB/QsfB60OYx48nR71AkY7RM+6iwZ8PQKv/VXSly3
	 xgW6WcVxd/pDXQDhpxNjQtvPoIcV6V/esmMMOMoohArN4ikV49k1yXwqVhUj9FQeTtd9f
	 pUOIeNfBL8U3j1c//Qazl67Vz+n3OqFa3NDuwWHd6KizBqQzxhQRCyET2FpjxXoM87w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798431720;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BmsCgt7+fPLimAHIBTpuvee+y5As0Tb0CfYBQACYbtQ=;
	b=RQUHAhZJJJeK5YccTWa1tGs7HZP9Qbtkujqt2ehISAUT1PCtpXj61sp0c9Lopz//rV+x
	 0hPNQYvGDgtI6bCzR8xTJrPfGtciYfGLVWyGrdMq+/womzXUpV/1HpWMK5na5rcunpkvV
	 3gpWvCbP00af0aniOy79AgS9JN8uhsLYGsuqGLd/pXa3G/WZEbtRUIuE4PKgHV7KSi5Jy
	 Edz6tXFRK9Gv0MDXdkdUyeLzuUhhOk5bdUrk+OTUz6Jul3EXI4xXtvZdfrY3gWa3PPz7u
	 KRpnH9Z3dHtUQoC0umHe2Nlyk+ivXnUUUglWnqTA9OD87nL+ij+uzdll7GO3XAydBMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+A3xAHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC118606A31F
	for <linux-raid@vger.kernel.org>; Mon, 28 Dec 2026 04:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+A3xAHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A93A1F000DB;
	Mon, 28 Dec 2026 04:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798431720;
	bh=BmsCgt7+fPLimAHIBTpuvee+y5As0Tb0CfYBQACYbtQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q+A3xAHgIfDDNlWe2VeqCa4S3BW4gf+B6gYvz2MoAzwKglZ2O/+7rIvp+zGAfSZxu
	 daFSR5U2TiOnD8JDPjgaaombUyQYtyXomQ6/3oC5PfZ/lFgT99VH9bYuWeLDSUjyqM
	 jhK+bN2TW5ZWjHMY8NLv86Bs6AltUlUc6BfIwv4O5qYNYbegjZcTzQ5fhnfHqsF1OA
	 /c8Mt13ezr91VUDkTLmCgyT1uVMAjMDdSC4OqTQS8C2NP9LcLi1xEr0N2jtH9BZ/+f
	 C3uN7EU79Kn4LE2m84C4k0CHAy9yCPViI4IARqy3HRw0nn1nEdh5tER3u4eMVbxIkn
	 5jX3DRY43HA3g==
Message-ID: <sashiko-outbox-289967@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md: check for a reshape before a resync
Reply-To: sashiko-reviews@lists.linux.dev
To: "Miroslav Cimerman" <mc@raidlab.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261228041134.2734962-1-mc@raidlab.org>
References: <20261228041134.2734962-1-mc@raidlab.org>
Content-Type: text/plain; charset=utf-8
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
Date: Mon, 28 Dec 2026 04:21:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md: missing Fixes tag for commit b7ee30f0efd1 in
  md_get_active_sync_action()
--

commit 8a90d93ccad71d1967d68bb12d42e0f78fcb005e
Author: Miroslav Cimerman <mc@raidlab.org>

> md: check for a reshape before a resync
>
> If the machine crashes during a reshape while the array is written,
> both resync_offset and reshape_position are set at the next start. md
> continues the reshape, but md_get_active_sync_action() checks
> resync_offset first and returns ACTION_RESYNC.
>
> md_finish_sync() then marks the resync as complete, although only the
> reshape has run. A stripe with a write in flight during the crash can
> keep wrong parity. After a disk failure, reads from it return wrong
> data.
>
> ->finish_reshape() is also not called. After a chunk size change, a
> RAID5 superblock keeps the old chunk size, and reads return wrong data
> after the next start. RAID10 starts the finished reshape again and hits
> a BUG_ON() in reshape_request().
>
> Check reshape_position first as in md_choose_sync_action() to make the
> resync run after the reshape.
>
> Found with FuzzyRAID, a fault injection tester for RAID.
>
> Fixes: 6dd3aa08e83b ("md: factor out sync completion update into helper")
> Fixes: 8ff59a72478d ("md: move finish_reshape to md_finish_sync()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Miroslav Cimerman <mc@raidlab.org>

[Severity: Low]
Should this also include a Fixes tag for the commit that introduced the
inverted check order in md_get_active_sync_action()?

  Fixes: b7ee30f0efd1 ("md: fix sync_action incorrect display during resync=
")

Commit b7ee30f0efd1 ("md: fix sync_action incorrect display during resync")
already made md_sync_action() return ACTION_RESYNC instead of
ACTION_RESHAPE for md_do_sync() and sysfs when both reshape_position and
resync_offset are set.

Without this Fixes tag, stable trees that have that commit without the
later January 2026 commits may miss the backport.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228041134.2734=
962-1-mc@raidlab.org?part=3D1
