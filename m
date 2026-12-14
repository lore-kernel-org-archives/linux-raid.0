Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250259;
	b=v6IGz8tNMKw1HUHrezw2cR47mnN8lyakv7dKt0smhk8QoXD/NBwYlOSR8gba6a0zhJwR
	 iuw1T9LKfaukuOL8ADP+a8+QFYIoPifOBVBl10lh44nX5VBeho3TEwbIa7X2QOyx69dVj
	 QipKALKfiyAoMCv1SDEsxLCu4xUKehQ6rENiJpXlBRk9xkIBcgLp+KcxHGNd2m4adRzlY
	 dPwfC0ABRTvUz6Z52b/UO2BdI0Gn53IXA/CHAm+hBMBxRvtnYT2YnHorroaO9b7nOHTSf
	 2sqBNuhMIK/E/JZeJwjJOmZrBWwJEOomHFbCKOFkT/lMSNz0AlwaxFl7mMjstnUqulg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=G/meHqyX82/nuaDsenaaVekoTdyDvhgLMXXSOQSh39I=;
	b=XC+YIuHOZnVdSikz5kuNZQCaubrsoims0x/S1UoHQKQQJ5rZGEdug9MeD4kDloezAQ21
	 80852cQn+3kTJ3ln1paTWclzlQx3sjXrRXojlqeaz0/9PShwfeVZlo7YgkaH21W6QdFW7
	 /3iI0Sbpo7YU6qhbbVlwPNldE254VKByrD2LOX/wVMUBP6l/P2RklCwx2MLCPq2d5RRnE
	 1xOn7GVZQR9v5FoAeZT7E7sRiVGBEP1rPpHbR1FgTZvisDzFy8ZPni4g95pvxBVCqG0wJ
	 5lY4eWPvv6az3k/gEIEZhib8xCSc8iLHVQzeYphB6efPlgv8qlnuL9ZHJCckh2hLb6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmnuBDYi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C80B606A687
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 12:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmnuBDYi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E2F61F01563;
	Mon, 14 Dec 2026 12:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250259;
	bh=G/meHqyX82/nuaDsenaaVekoTdyDvhgLMXXSOQSh39I=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kmnuBDYirDz28/EGRyWe+i2+By0cK3Zipsn7OWXT8TUnU9q1+BX7kltY75w2kCDu7
	 bpT0ydYzxK3H0TEGtmKuCuXQ7CwyEQnuqQ8eq4tVBMpVXYwJZGSktoYD8q3+Qlxz4f
	 sC8lGrpwAk8N6aRikwPP/lNSHPVgZWi86wxBENgKamQ3aWPUSOy3x+ZUZULAoPGb4Q
	 v2SoAzqZzYM6giUtMnxhT8QoJ0Eit7GUl/4WAxuJ9mV0+ZaIwyv/Han5nIp22zZdtq
	 4HrNPBHY06b+LCUDxgpM5uYd4IkKfzcJySNu4ChtDdlAh5izGPRRJgftdh1osIUCIe
	 HWPIwSmqSrNzw==
Message-ID: <sashiko-outbox-268513@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md: keep active_io in atomic mode until the array runs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qiliang Yuan" <qiliang.yuan@linux.dev>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261214-feat-md-active-io-atomic-v1-1-9f9340deb406@linux.dev>
References: <20261214-feat-md-active-io-atomic-v1-1-9f9340deb406@linux.dev>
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
Date: Mon, 14 Dec 2026 12:10:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md: __md_stop() async active_io switch races with
  percpu_ref_exit() UAF
--

commit 26730972b9eddcdff6ce4ec4ebc229fecd08e59e
Author: Qiliang Yuan <qiliang.yuan@linux.dev>

md: keep active_io in atomic mode until the array runs

This commit initializes mddev->active_io in atomic mode, switches it to per=
cpu
mode in md_run() after setting the personality, and switches it back to ato=
mic
mode in __md_stop() to avoid waiting for RCU grace periods when suspending =
an
array before it runs.

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 03e35386a8028..6a5fa40208ffb 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c

[ ... ]

> @@ -7119,6 +7121,7 @@ static void __md_stop(struct mddev *mddev)
>  	spin_lock(&mddev->lock);
>  	mddev->pers =3D NULL;
>  	spin_unlock(&mddev->lock);
> +	percpu_ref_switch_to_atomic(&mddev->active_io, NULL);
>  	if (mddev->private)
>  		pers->free(mddev, mddev->private);
>  	mddev->private =3D NULL;

[Severity: Medium]
Can this asynchronous switch to atomic mode race with percpu_ref_exit() and
cause a use-after-free of mddev->active_io and mddev?

Writing "clear" to the array_state sysfs attribute enters array_state_store=
()
and calls do_md_stop(mddev, 0) -> __md_stop() without calling mddev_suspend=
(),
so mddev->active_io is still in percpu mode.  percpu_ref_switch_to_atomic()
queues percpu_ref_switch_to_atomic_rcu() and returns without waiting.

CPU0                                CPU1
array_state_store("clear")
  do_md_stop(mddev, 0)
    __md_stop(mddev)
      percpu_ref_switch_to_atomic()
        call_rcu_hurry(...)
  mddev_put(mddev)
    queue_work(&mddev->del_work)
                                    mddev_delayed_delete()
                                      ... -> mddev_free()
                                        percpu_ref_exit(&mddev->active_io)
                                        kfree(mddev)
percpu_ref_switch_to_atomic_rcu()
  percpu_ref_call_confirm_rcu()
    data->confirm_switch(ref)  <-- use-after-free

__percpu_ref_exit() hits WARN_ON_ONCE(ref->data && ref->data->confirm_switc=
h)
and frees the percpu counter and ref->data while &data->rcu is still queued.
When percpu_ref_switch_to_atomic_rcu() later runs, it writes to freed slab
memory and invokes freed function pointers.

Even percpu_ref_switch_to_atomic_sync() alone leaves a narrow window because
percpu_ref_call_confirm_rcu() wakes percpu_ref_switch_waitq before calling
percpu_ref_put().  Suspending mddev before __md_stop() or ensuring the RCU
callback has finished before percpu_ref_exit() would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-feat-md-ac=
tive-io-atomic-v1-1-9f9340deb406@linux.dev?part=3D1
