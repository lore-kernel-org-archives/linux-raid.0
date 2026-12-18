Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585446;
	b=CLYWTUteRxSLacUrKSDHSVek4JaHWeigCExNw4tl+9QsX50dWB3+AkVCw52VD+B9j24a
	 xFkAy5U+We+WupQXc4hH+EKSB1QQ3cW6UxgENRXKB32BNyeUdWTytSbg2HVCpE0TFWmQc
	 o271rSICwE9/BeKNhDa71okAth+JzTXDIrCQo4QuxDxsPUr01iLNTrPfIPuLXMTiF2Zu9
	 j7YFTFPyR4ToCpVRydTcoLxRnCN5GpVABeyj4chYlvlRRGG9vSzl1BcHIv1Gk5/X5va7J
	 li4BaE5rlOVxBS0FOQUpiqqfFqaGwItecf+InUc0W1WGVjCtU5TghbaW8Mqx6nUWJsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585446;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Knlo/qrGNhUBIp8gonUz0GO9NR3E2L+XqepkoEWPc/A=;
	b=Viq3fL0uT140tYtiFeitTNEwmjQihGtXGnpXtpe6t/VodrwN3M6g3V/H8RxyH1npLNdv
	 twbGSqPUmoGH4JbZ6vsHeftj8DqF6VJDBfj5VAeeEA/vKd2TBBdwm6ngUpr/v8sq7+hnr
	 WZ9X5ae2oh6yWhVex8pbvq+q4XnO6O0kZQtqbtP7cDFz2toemfrF8gNV5zCaD3pXBlh9B
	 IHHRpUTKevQKRlKdiKgWIAjfXCk6XAKtK7DdDSto5RjhGeJJtwCGXBZqLmdFPu825SVrW
	 HGEg+MhSuqJ/0ef42NG5ArYiEwSiamA2zD65UyijRWzHAibC2qmn32ZGgcjpsiPrcqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksuVrDT2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91A2606A32D
	for <linux-raid@vger.kernel.org>; Fri, 18 Dec 2026 09:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksuVrDT2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64C311F000D9;
	Fri, 18 Dec 2026 09:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797585445;
	bh=Knlo/qrGNhUBIp8gonUz0GO9NR3E2L+XqepkoEWPc/A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ksuVrDT2h/1VNC/Ma4YeKV/1PjdvTSVvzbKSZi5uTTjqXEOmraJuhYD60Tiyv15p8
	 bSQKkyAplR0ekbziyv3evF9bAY5+bi0GK0KRRQwgs5USnxS4ImDoG5bCqMi917khY9
	 MNRxiF9YZWLttOKhZXDlKlHZzZdIvEeC3w9GHrRsStwzMHPZHhQPlv72F+Od9Tmbm6
	 MrJZNeoLL2cvZTcKjFTLbu1mnPLb3FAwmHFa6vc6MlBGSNkGnQziFK73We2gLdxZWP
	 CQD022UxqpynvJJUlpguQ4zPC1p2AlZp68h6WLprRhyK2cRwLfhXKM5uqnf+a5jnLR
	 joCgdoPysQwZw==
Message-ID: <sashiko-outbox-277129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6/6] md/raid10: fix lost write for write IO that waits
 for blocked rdev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Li Youhong" <dayou5941@163.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261218085425.1168894-7-dayou5941@163.com>
References: <20261218085425.1168894-1-dayou5941@163.com>
 <20261218085425.1168894-7-dayou5941@163.com>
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
Date: Fri, 18 Dec 2026 09:17:25 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid10: wait_blocked_dev() retries on stale layout after
  barrier drop
--

commit 0a482ea66633865fe2cc7cf085748f4886e129b4
Author: Li Youhong <liyouhong@kylinos.cn>

md/raid10: fix lost write for write IO that waits for blocked rdev

This commit makes wait_blocked_dev() return whether it waited for a blocked
rdev, and retries raid10_write_request() from regular_request_wait() when it
did so that the bio layout is recalculated.

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index d49a64e9bd466..52abfdeba6819 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -1318,8 +1324,11 @@ static void wait_blocked_dev(struct mddev *mddev, =
struct r10bio *r10_bio)
>  			__func__, blocked_rdev->raid_disk);
>  		md_wait_for_blocked_rdev(blocked_rdev, mddev);
>  		wait_barrier(conf);
> +		waited =3D true;
>  		goto retry_wait;
>  	}
> +
> +	return waited;
>  }

[Severity: Medium]
Should wait_blocked_dev() return immediately after md_wait_for_blocked_rdev=
()
for non-discard writes instead of jumping back to retry_wait with a stale
r10_bio->devs[] layout?

While the barrier is dropped, a concurrent reshape can advance past
r10_bio->sector and remap it to different disks and offsets.  Looping back
to retry_wait keeps inspecting the old r10_bio->devs[] entries, so an
obsolete blocked disk can stall the write indefinitely.

The retry_wait iteration also checks rdev_has_badblock() against the stale
devnum and addr, which can spuriously set BlockedBadBlocks on an unrelated
disk.  Re-acquiring the barrier before returning also causes an unnecessary
wait_barrier()/allow_barrier()/wait_barrier() cycle on every retry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218085425.1168=
894-1-dayou5941@163.com?part=3D6
