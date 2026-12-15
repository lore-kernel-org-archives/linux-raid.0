Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323906;
	b=0wEh25OIsNT3rD0VZxEHXO9AGHeKk7rxK5uY0Sj/9yHGVBNKq6QZVeEb2snlCKARJ2/6
	 MJ9LNglQmmDiB3UfX8RWu6WCJ8f/aOED2jnm7xNISLx7KSb3TXcpF02l/XhAHgrBZRmat
	 d2IBcfgDPtzvYfb5MNzxSaP/gn/8kvzxCjpD23lLMqWvb0ksVl3Kv1L1N+JON5WsbRyd4
	 HO0k2Av0Aq5X4bx27+MFC9NFta8c28pdSCdMaC2EYkJPw1Zh8WGe/pz/Ixf97tRi8pxT4
	 rs/mxQ+kSXeOaIcjGhxhYLJ31Rl+yCCZuLpwkZxyZnMKj8omBzNOlfQtjoTINxoppbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=E50dEc7gZThnPLlAGu9OBIiBMaHdq1jXXP2/m7ykhq0=;
	b=ULPjUNQoSppQjn880UhOKKKoW7Mu/5FZQh3DKu7/fMRvPertTsd2MuC7rbtx70BOc6Ta
	 lTm/NwTfQA3zk3PuDzsU2J+7iIRuTdr16iQamg2ToYI+AFTTdEetQnY1ECdLqFUx33ZJM
	 vyfSnvh3QWKO/a45itaKQqtNFd4avktAoSO/idaltokE2R/NmjrcuWG5Fu37/B7TxyiPF
	 hlYVB67bPN6IHut2XPsPcOmPZqrCHEttu+Z0xZqqtpwxDyRwE4yZGbz0eOTX7OcY+Z9/D
	 WGGixo8xtup7Mg/FtOKL0afhqRgvAZXxUF5gRDHUQl0h4bW/gKFK6TgYQuFUjQjkuLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy736Upl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4892606A31D
	for <linux-raid@vger.kernel.org>; Tue, 15 Dec 2026 08:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iy736Upl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81BE51F01564;
	Tue, 15 Dec 2026 08:38:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797323906;
	bh=E50dEc7gZThnPLlAGu9OBIiBMaHdq1jXXP2/m7ykhq0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iy736Uplg/aIzwQCUnGPH/92Q5wm3gl1vxDrSnIpO44Y+pZfvYb2OjxreRJAgwYVS
	 M8Y9Tz9rEcRrvFeDjozWWQ8xC+CoPOVbxd8L7wb7TahlvWELVFjSfyLwWnhRhaVsWg
	 Ycdrbrh6KecoRuE/WfPM4zSJU5WVn9Urd94Kr1ERAAqHJ4GaDngA5RaCWzcUxMzhhn
	 9BadrlfsrfPbf+9Y/sfWULCYl+yTGKiha84jtU6B4a6ewIjuE++wXqGp78MHEBDO2N
	 zjPm9DMHJCbjrZthBK2bc9OpngcF7zSUMHVhZ4aaKtN5cVw1pThOLjaYgQ23ofWqye
	 KqRceWmN5M+/A==
Message-ID: <sashiko-outbox-270226@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md: fix NULL pointer dereference in action_store()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiacheng Xu" <jiacheng.98@bytedance.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261215082616.54811-1-jiacheng.98@bytedance.com>
References: <20261215082616.54811-1-jiacheng.98@bytedance.com>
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
Date: Tue, 15 Dec 2026 08:38:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md: action_store() under-lock check omits pers->sync_request
--

commit 88fe6bfcd4693ff06b8147138ec2056e8f189df2
Author: Jiacheng Xu <jiacheng.98@bytedance.com>

md: fix NULL pointer dereference in action_store()

This commit re-checks mddev->pers under reconfig_mutex in action_store()
and returns -ENODEV via the out path if the array was stopped while
waiting for the lock.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 680b34a63cb3d..62e9cd3427fad 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c
> @@ -5292,6 +5292,17 @@ action_store(struct mddev *mddev, const char *page=
, size_t len)
>  		return ret;
>  	}
> =20
> +	/*
> +	 * The array can be stopped while we are waiting for reconfig_mutex,
> +	 * in which case __md_stop() has already cleared mddev->pers.  The
> +	 * check before mddev_suspend() is unlocked, so re-check under the
> +	 * lock.
> +	 */
> +	if (!mddev->pers) {
> +		ret =3D -ENODEV;
> +		goto out;
> +	}

[Severity: Medium]
Should this under-lock check also test !mddev->pers->sync_request?

The unlocked check at the start of action_store() tests both mddev->pers
and mddev->pers->sync_request.  While waiting for reconfig_mutex, a
concurrent level_store() can take over the array with raid0 (where
sync_request is NULL), and mddev_unlock() drops reconfig_mutex first:

CPU0                                CPU1
action_store()
  check !pers || !pers->sync_request
                                    level_store()
                                      mddev_lock()
                                      mddev->pers =3D &raid0_personality
                                      mddev->to_remove =3D &md_redundancy_g=
roup
                                      mddev_unlock()
                                        mutex_unlock(&reconfig_mutex)
                                        sysfs_remove_group()  /* waits */
  mddev_lock()
  !mddev->pers is false             <-- pers->sync_request is NULL
  sets mddev->recovery, returns len

Because mddev->pers is non-NULL, action_store() mutates mddev->recovery
(and switches mddev->ro to MD_RDWR) and returns success instead of
-EINVAL.  With no mddev->thread on raid0, those stale recovery flags
persist if the array is later converted back to a redundant level.

Keeping the unlocked check (-EINVAL) alongside this check (-ENODEV) also
makes the error for a stopped array depend on race timing.  Moving the
full !mddev->pers || !mddev->pers->sync_request check under reconfig_mutex
(like serialize_policy_store()) fixes both the takeover race and errno.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215082616.5481=
1-1-jiacheng.98@bytedance.com?part=3D1
