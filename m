Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322788;
	b=dWuVAcw2g64J72zhfWz6hIdZzioK3CY67cyg+4W4kiISPci6CDau1sHfuF00VHxQThay
	 IVRKbYxq/KDjkXFfWx5kYg2QcTFNWQKL0gCO2U+eydRZCBMbYXxEzU3orHdY2XtHyb5cX
	 VZVJiL/mL24c4EipLXheXQJP7icI4Dz2C+PfWJTpS3cVEXt3uyWcx9SKxJCdPHf5qQsdy
	 FG5iG47Nz7Fd5tnmARNs5V0bibaGFt06sKwb8lQSbLPS8OxMgJ/Afa53sAguFMRHDcw3N
	 lt0IjXYVshKg3cJ8iKaf1tmLynILu3VMd5uY6yVDkNTlYcFlnvxeVg2Jig1+uuNXvFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322788;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PVSgDSegI5WpUtOBkm5yJtjJzfXUxJEzoJN9vbwrDjg=;
	b=djsI8p9m+OW6qyx0Gj0V03w+hDaTbdrSXeHAjIbhFHLhsZZsJhv5GIkPgGuVUX/WlPX4
	 Gio+02jfEgkNdGtoLnZvlnpw1gaVmoHB4uzT4pPR9ZQdbiD2M7QTMH7D/HS6a021Gd0A1
	 Y3SOux9btIxJICWv9BmtNgM3NgL5/wzSky9ANrEPrZTXijHq9fXW683OOAYoQga2Gk/d5
	 8bPUcEN+6lJcrJuKfdlIBgqqi5SLMcKteQtZweGWgEdgj9ewd/U+ijw0HobhNVLwgFI6M
	 irBBP5DsoOsn5x6V/CkfgkN7GsSAKCLaZNgqUbnMBtxDkfnr516SjleqrvIWG3lolrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuXSYfgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34ADA606A31D
	for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 08:19:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iuXSYfgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1EF1F01566;
	Tue, 15 Dec 2026 08:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797322787;
	bh=PVSgDSegI5WpUtOBkm5yJtjJzfXUxJEzoJN9vbwrDjg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iuXSYfgk7A3UX1pfa5yXmnXPnrh947kOoDjgtTNjlC7qkMkVQYZ97Zy81kXJIpAnR
	 fB3t27IqQYHnRPLg4JLo35ckz9cWLKTYi7aaRXtFEygBOGLQpIRxF0Aq497PpL72ri
	 eGq5tXfVVmvkn3C0AgI6gudiGZxQgCLNDGHMMAojISRP0guFqQiOR2nIUYcYzaK4x2
	 E0q6XV9B2SJpEQ+eyRvZL0S/ouwpDyK4ExCTvl2Agd2zc5VwzU1zHlZW9LpJdXYKFy
	 kC9Zh2x8/sc2gf0rvBVJgkpwxSLUKBiY3J4Te+LlcYUGhzgiJqUBtULam8JzWpTZIy
	 QSNh6Fbr7k8EA==
Message-ID: <sashiko-outbox-270184@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1] md: fix NULL pointer dereference in action_store()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiacheng Xu" <jiacheng.98@bytedance.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261215080631.44093-1-jiacheng.98@bytedance.com>
References: <20261215080631.44093-1-jiacheng.98@bytedance.com>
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
Date: Tue, 15 Dec 2026 08:19:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md: incorrect Fixes tag commit attribution for action_store()
  race
--

commit 9c4d66708fa26281bcfc7af615b31be9fba2cabc
Author: Jiacheng Xu <jiacheng.98@bytedance.com>

> md: fix NULL pointer dereference in action_store()
>
> Writing "reshape" to /sys/block/mdX/md/sync_action while the array is
> being stopped can dereference a NULL mddev->pers.
>
> action_store() checks mddev->pers before taking reconfig_mutex and, for
> reshape, suspends the array before taking the lock. If do_md_stop() gets
> the lock first, __md_stop() clears mddev->pers before the writer acquires
> the lock. With the default legacy_async_del_gendisk mode, MD_DELETED is
> not set, so mddev_lock() succeeds and mddev_start_reshape() dereferences
> the NULL pointer.
>
> Re-check mddev->pers after taking reconfig_mutex and return -ENODEV if
> the array was stopped in the meantime. Use the existing out path so a
> reshape operation resumes the array before returning.
>
> Fixes: 25db5f284fb8 ("md: add legacy_async_del_gendisk mode")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>

[Severity: Low]
Does the Fixes tag point to the commit that introduced this race?  Citing
25db5f284fb8 ("md: add legacy_async_del_gendisk mode") alongside
Cc: stable@vger.kernel.org will cause stable tooling to skip older stable
kernels that are also affected.

The missing re-check under reconfig_mutex goes back to 6791875e2e53
("md: make reconfig_mutex optional for writes to md sysfs files."), which
moved mddev_lock() out of md_attr_store() and into action_store().

Even with legacy_async_del_gendisk disabled, writing "inactive" to
array_state calls do_md_stop(mddev, 2), which clears mddev->pers without
setting MD_DELETED.

Should this instead be:

  Fixes: 6791875e2e53 ("md: make reconfig_mutex optional for writes to md s=
ysfs files.")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215080631.4409=
3-1-jiacheng.98@bytedance.com?part=3D1
