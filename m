Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328819;
	b=qVZoWoErlcniHjBvW/sWzcfKF61S5OvTehHKxzJH2NT3ERcVk+eCy8kKdIsPU1z+0Gdy
	 XZtAiDx3GJ96a6kF2c3JHAas6Mn2CM7Kr7+Ce8rtLSnRWCJaSk5S9PtyfhFJR/GfrYLl5
	 +c4LQu3O4U1JFZFmEOAo7jK+uCzYtNGzlW8vsR3cBVA7/czSnjuFy9H2owendJ8fPkSat
	 5/MqtvRPtDu4JLGVnp1WUMgZGjS8IlshygHYDQ95w6EbDf0XTzjs86P80Eb8vEbAJ1hGs
	 Jo8LvXb4lKrFZPrGu3ekJTKi8PKb97WUPAJBqm7MykdRCN4FjwsEs1P+ShhFSDnOMkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328819;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PtJeXEgxW2PyvIjeDWV2Q0vCaRBZhiiMp4aAjeBovNw=;
	b=Kw5kEQ6KjO35X+ocz4ehGRhACE8exuj4QRkUyR56xM7bjmKXh2+uxFMOdRDczV6m0nPi
	 zAOHhgRiU9fis58mu8yysWmADnMj1Cx78Clm6RHGXXqB832Yhl8mWIKAct0Fk8i/VdTdP
	 IspYDWviZJYYLexlBgQXu2JzpYufOVdkNsHQcBYyyJrtvAev4wigCOAIwieGmxK4eo0Ab
	 IXAUDaHREDZ/y2CyfBP1jiVuMAnl9yzV68o5EK24L5mPqGTYD0iS/w/CCIQPljkga+NyK
	 bwEhjV+M4L8Xu0P60qtJueuMdmP3ttMVWTrYogCwje0y4N3eqXwNmgrRuB0iMs9F5WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEvkw3pG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F6F606A33C;
	Tue, 15 Dec 2026 10:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jEvkw3pG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1901F00936;
	Tue, 15 Dec 2026 10:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797328819;
	bh=PtJeXEgxW2PyvIjeDWV2Q0vCaRBZhiiMp4aAjeBovNw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=jEvkw3pGLTzWmwJ9k5WXybYpQR4AedzywR4uIcBlYyvKiSweo0G4jcY3i77r2qQ6k
	 ohigm/N9RncVQQ/wuvHc7/7d3uvrmHUKbWhKNWN7ezYXz1u9KOVY2tVxPTSGHKexz9
	 xMU0jf+OXmDxZJHCdV08Q5uY1LLf+5bGH7/WRp9WCiQE031pJgIa2nvtfodpMzk0vJ
	 AYhnfj+ka02vD/BO0Pq1myltVf7Sebc0fH1HMsTqxIKbvnmxEaU7PbSoKH2y3dAXg6
	 6HcDfBc5NQbxtMqSmlnVj0ZY93x3Anc+lJOTa3acNYfcQvUIQyJH8FjBB0Bsg62Gw5
	 WtBW1klmdkeGA==
Message-ID: <sashiko-outbox-270344@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y 13/17] dm-raid: Fix WARN_ON_ONCE check for
 sync_thread in raid_resume
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yunye Zhao" <yunye.zhao@linux.alibaba.com>
Cc: "Song Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Yu Kuai" <yukuai@fnnas.com>, "Xiao
 Ni" <xiao@kernel.org>, "Li Nan" <magiclinan@didiglobal.com>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Alasdair
 Kergon" <agk@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, joseph.qi@linux.alibaba.com, linux-raid@vger.kernel.org, dm-devel@lists.linux.dev
In-Reply-To: <20261215094737.97638-14-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-1-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-2-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-3-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-4-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-5-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-7-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-8-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-9-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-10-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-11-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-12-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-13-yunye.zhao@linux.alibaba.com>
 <20261215094737.97638-14-yunye.zhao@linux.alibaba.com>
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
Date: Tue, 15 Dec 2026 10:00:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dm-raid: missing return in raid_message() breaks frozen and
  idle commands
--

commit 1c88bebf60b39304e61c316747752e1305113319
Author: Benjamin Marzinski <bmarzins@redhat.com>

dm-raid: Fix WARN_ON_ONCE check for sync_thread in raid_resume

This commit updates raid_resume() to check whether mddev->sync_thread is
non-NULL under mddev->reconfig_mutex instead of testing
MD_RECOVERY_RUNNING.

> diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> index b569ed48293a9..f202d56b37afb 100644
> --- a/drivers/md/dm-raid.c
> +++ b/drivers/md/dm-raid.c
> @@ -4104,10 +4104,11 @@ static void raid_resume(struct dm_target *ti)
>  		if (mddev->delta_disks < 0)
>  			rs_set_capacity(rs);
> =20
> +		mddev_lock_nointr(mddev);
>  		WARN_ON_ONCE(!test_bit(MD_RECOVERY_FROZEN, &mddev->recovery));
> -		WARN_ON_ONCE(test_bit(MD_RECOVERY_RUNNING, &mddev->recovery));
> +		WARN_ON_ONCE(rcu_dereference_protected(mddev->sync_thread,
> +						       lockdep_is_held(&mddev->reconfig_mutex)));
>  		clear_bit(RT_FLAG_RS_FROZEN, &rs->runtime_flags);
> -		mddev_lock_nointr(mddev);
>  		mddev->ro =3D 0;
>  		mddev->in_sync =3D 0;
>  		md_unfrozen_sync_thread(mddev);

[Severity: Medium]
Does raid_message() fall through after handling the "frozen" and "idle"
messages instead of returning 0?

This regression was introduced earlier in this series by commit
"md/dm-raid: don't call md_reap_sync_thread() directly":

drivers/md/dm-raid.c:raid_message() {
	...
	if (!strcasecmp(argv[0], "frozen")) {
		ret =3D mddev_lock(mddev);
		if (ret)
			return ret;

		md_frozen_sync_thread(mddev);
		mddev_unlock(mddev);
	} else if (!strcasecmp(argv[0], "idle")) {
		ret =3D mddev_lock(mddev);
		if (ret)
			return ret;

		md_idle_sync_thread(mddev);
		mddev_unlock(mddev);
	}

	clear_bit(MD_RECOVERY_FROZEN, &mddev->recovery);
	if (decipher_sync_action(mddev, mddev->recovery) !=3D st_idle)
		return -EBUSY;
	...
}

Because neither branch returns after mddev_unlock(mddev), a "frozen"
message immediately clears MD_RECOVERY_FROZEN (undoing the freeze) and
both "frozen" and "idle" messages fail with -EBUSY or -EINVAL instead of
returning 0.

Adding return 0 at the end of both branches, or backporting the upstream
follow-up fix for cd32b27a66db ("md/dm-raid: don't call
md_reap_sync_thread() directly"), would resolve this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215094737.9763=
8-1-yunye.zhao@linux.alibaba.com?part=3D13
