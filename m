Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922628;
	b=Su7dffWnCBITn1ls9aQo1jEpp7bKow2OOfSB9J/IYRwYMj8YgQV+yh1YK4JJf/v5/woR
	 PI3rItyk/ogsv4ZfUKP+KbpCrFP+zE+Bqj83hSgAz3RUwhH1QpQ8pozUdPxgH/5EgC6ba
	 Uwj9CNo+uMNFu9XlWM2IyLhFR+x8W9lQJYgxqsU7T8n6vRxLmzxbKYRx65xvpaZFyHY61
	 0JR9+0O7MgvscggT9bBuqmu96sdtu8s2o5hLBvxOArZGj62bI7zoiLcl/GLhRgkck9yZN
	 nb47Y9eSSn+BcASgUM7jhWIN64KqO2zYibjikWQFJhiWPdRbXs4L2UFBAc/DyZZ1LzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922628;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xnio75zLVc/QDmqexNXSmqY5zVqaiEgHon5meMM/4UU=;
	b=PLaoq4PSnizAadoGjG5FCuUVYR6oPOkdgYwTkJyifkY+NV31nrXzjbeBlxXPkdnQQTu/
	 EwIips/5vd9mL9uEc+EEMl7lURSSMdNHGI8t2kxJyBx7APAS4jWa8LYv10A0/ETc6LtJQ
	 J0YYC86i1k8CXQDqxETKNUvoeSAM4PN8U5mLczK0lv9Sxr+XjItpAURcpq+AsutARvjZq
	 M57PwHUEsyebbPpnO0KUFI6o9e2/TfgLY/6XQDE5JVq9JMARuCroOJrHJ8/phGenYnKfc
	 JKXzNo3KV++yP3I4vSWR7EczkonU2yNsVnNCiBHk6/YewnWP3jQvn8fvNMWGDaTCQ5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzlyX5Jr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19649606A33B
	for <linux-raid@vger.kernel.org>; Tue, 22 Dec 2026 06:57:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzlyX5Jr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC151F000D9;
	Tue, 22 Dec 2026 06:57:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797922627;
	bh=Xnio75zLVc/QDmqexNXSmqY5zVqaiEgHon5meMM/4UU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lzlyX5JrBDjXyKnbnWZ6E06lX74UOd+IwmVuAiwGyT3kVKs55qSS4CpF4qrv2Q7Cj
	 3mHtIAkSInpFlATEuj50AEm4znQlopgFkl9s5+HKwUDVD6pL6WVm4xTnxylPFxxF32
	 OWRdJZL7fT2Mt6cNfulNl0ZxgMWhgq1sqAuxpu6wlVyBbQU6zan5L4DVefWw05iEjW
	 jBBH3aUQ5aS1FpOLQFZaAJYiuSCG4SXbfVMbNTH6kNfeaY2hOZBpcw9AQqjqkBs8YT
	 Liwwim+7Pd7+dQXwbjUHxabVIe9VZBxLnbuEZ+ggCncJ6ylWe6wxt0xumSYQZnIXv6
	 /siNDehqHWRXQ==
Message-ID: <sashiko-outbox-283900@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid5: fix native md soft lockup on interrupted
 reshape
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>, linux-raid@vger.kernel.org
Cc: yukuai@fygo.io
In-Reply-To: <20261222064513.10427-1-yunye.zhao@linux.alibaba.com>
References: <20261222064513.10427-1-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 22 Dec 2026 06:57:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid5: duplicate is_md_suspended() and access
  mddev->active_io directly
--

commit 6e7c3a0fe470d8f55f105d654868bf82f433e75e
Author: Yunye Zhao <yunye.zhao@linux.alibaba.com>

md/raid5: fix native md soft lockup on interrupted reshape

This commit gates the STRIPE_WAIT_RESHAPE return in make_stripe_request()
for native md arrays on percpu_ref_is_dying(&mddev->active_io), so I/O
sleeps on conf->wait_for_reshape instead of requeuing in a tight loop
when reshape is interrupted on a non-suspended array.

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index 29d4f57e4b545..dabfa7a5055a9 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c
> @@ -6252,8 +6252,9 @@ static enum stripe_result make_stripe_request(struc=
t mddev *mddev,
>  	raid5_release_stripe(sh);
>  out:
>  	if (ret =3D=3D STRIPE_SCHEDULE_AND_RETRY && reshape_interrupted(mddev))=
 {
> -		if (!mddev_is_dm(mddev) ||
> -		    test_bit(MD_DM_SUSPENDING, &mddev->flags)) {
> +		if (mddev_is_dm(mddev) ?
> +		    test_bit(MD_DM_SUSPENDING, &mddev->flags) :
> +		    percpu_ref_is_dying(&mddev->active_io)) {

[Severity: Low]
Could make_stripe_request() reuse is_md_suspended() instead of reaching
directly into mddev->active_io?

drivers/md/md.c already defines is_md_suspended() with this exact
percpu_ref_is_dying(&mddev->active_io) check, and mddev->active_io is
otherwise private to md.c.  Moving is_md_suspended() to drivers/md/md.h
as a static inline helper alongside mddev_is_dm() and
reshape_interrupted() would keep the suspend predicate in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222064513.1042=
7-1-yunye.zhao@linux.alibaba.com?part=3D1
