Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798258013;
	b=Y3BHlId1Pa+qBO7Jml45Da9udhA1Qlk85BLieCNDIQnkcuKmuS1aMtfdzSQZU0l3XcLK
	 Oi3PO41NgtNDET6Dg8pP4Ea4jqpsxkzecWndDxoCMUxU9rveFZv+0+q5yxw6906lBcJn+
	 OAQIJNEFZYEbBc3dUYSBBTdAFx+8qowXnYep7yfWfwahmRYh6Sq7En66zIJNj8hqqV1i5
	 7cOwcEeq8ArHVBpOk0dH6TqtX/AvJCyUOErzoUHD6ZTUVLirHNtmPTyURI2YByVI+gV63
	 Z1GLN6yOTc1S/7mrDvT/fhRWB3o8DP14EhXr3nZDn3Gh9VKJ7xdy4wUTm1Rrdcb4RcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798258013;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/J/rZ0MGsVM6H814Vnqpkv70c5PnEdZee2Kt1G2EjlQ=;
	b=mRbwagYOf7zoLmeVHymS0SKvXBn0LmSQAXi+2A3zB1WUv0oaWz21D9bk6FErHiW3K4O/
	 neBXDq+vRtJnXWqMOwYF3RIURe/xJgqfGu09hnqw+RSkQBEyOj2GHgRKhj4KE77eqI4My
	 fj/dUWSWbq4CeSIuNomV7GigFf33j6t+N4vgfelpaVSGoLgcevw3f56mbcpm210UX3+lf
	 lD+xashwtnls9aquvygyUwNmrbbQaS9TKwT/V2rpDxbOJpVakv3BGV2kEb9lJYSBe+k6M
	 70KU4OfV8tVTOcG8rJf5pwvc/hqBn6zej32OBA7gahpyh6XjPRMsRmrCOn6Xi9c8P1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lExPq3hM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53604606A31A
	for <linux-raid@vger.kernel.org>; Sat, 26 Dec 2026 04:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lExPq3hM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C04B01F000D9;
	Sat, 26 Dec 2026 04:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798258012;
	bh=/J/rZ0MGsVM6H814Vnqpkv70c5PnEdZee2Kt1G2EjlQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lExPq3hMMLLtwXrxgwXuTenr94M8U+RzeWyjT5miQPY6Da5ozv07bxepDMHThcyME
	 3opaobbB0xcoGbFfEuNwfADgCdch8kzK2tOyMuJ0PB0q3w4Im+p8ea41/qdBgLy9Ed
	 nC3erto7Rq1RzDZp1wKMtebHxia+dATrqP8J6gGxT+wQgYJos/7Yb+SvsN4RZfWf/p
	 SGJtEQyCAPWpu4c0NiM4R8Lrr/4vODRzWIII7PTAX6V0+mP4G07ZMqekmIhoG0jbWz
	 Qk57q7kRzfjktfLu+eE4TvCJ96DqF9Vq1O9cceNfkY97gVylrkUOY6GfH7tenmqus1
	 tv8G29JmxAJ/Q==
Message-ID: <sashiko-outbox-288642@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] md/raid5: set STRIPE_EXPANDING after the zeroed blocks
 are marked
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261226-md-raid5-expanding-1@snowrabbit.org>
References: <20261226-md-raid5-expanding-1@snowrabbit.org>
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
Date: Sat, 26 Dec 2026 04:06:52 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md/raid5: missing barrier before R5_Expanded in
  handle_stripe_expansion()
--

commit b9fddf360dc27fa4e0d6ed6ffea66c636bb7f09e
Author: Showta Ishizaki <zakinko@snowrabbit.org>

md/raid5: set STRIPE_EXPANDING after the zeroed blocks are marked

This commit moves set_bit(STRIPE_EXPANDING, &sh->state) in reshape_request()
after the loop that zeroes blocks beyond the old array end and marks them
R5_Expanded, and adds memory barriers to pair that ordering with
handle_stripe_expansion().

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index 29d4f57e4b545..e23ae3364fe7f 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c
> @@ -4707,6 +4707,12 @@ static void handle_stripe_expansion(struct r5conf =
*conf, struct stripe_head *sh)
> =20
>  			set_bit(R5_Expanded, &sh2->dev[dd_idx].flags);
>  			set_bit(R5_UPTODATE, &sh2->dev[dd_idx].flags);
> +			/* Another thread can copy a block to this stripe now.
> +			 * One of the two must see that all are there.  This
> +			 * also pairs with reshape_request(): the marks of the
> +			 * zeroed blocks are read after STRIPE_EXPANDING.
> +			 */
> +			smp_mb__after_atomic();
>  			for (j =3D 0; j < conf->raid_disks; j++)
>  				if (j !=3D sh2->pd_idx &&
>  				    j !=3D sh2->qd_idx &&

[Severity: Medium]
Does handle_stripe_expansion() also need an acquire or read barrier between
testing STRIPE_EXPANDING and testing R5_Expanded earlier in the loop?

The new smp_mb__after_atomic() orders the final scan loop, but does not
order the earlier check that skips already-expanded blocks:

drivers/md/raid5.c:handle_stripe_expansion() {
    ...
			if (!test_bit(STRIPE_EXPANDING, &sh2->state) ||
			   test_bit(R5_Expanded, &sh2->dev[dd_idx].flags)) {
				/* must have already done this block */
				raid5_release_stripe(sh2);
				continue;
			}
    ...
}

test_bit() has no acquire semantics, and a control dependency does not order
Load->Load on weakly ordered architectures (arm64, powerpc, riscv):

CPU0 (reshape_request)        CPU1 (handle_stripe_expansion)
memset(..., 0, ...)
set_bit(R5_Expanded, ...)
smp_mb__before_atomic()
set_bit(STRIPE_EXPANDING, ...)
                              test_bit(R5_Expanded, ...) -> 0 (reordered)
                              test_bit(STRIPE_EXPANDING, ...) -> 1
                              async_memcpy(...)  <-- overwrites zeroed block

This hits a zeroed block when growing disks and chunk_sectors with
mddev->dev_sectors unaligned to the new chunk size.

raid5_size() masks dev_sectors down by both chunk sizes, while
reshape_request() clamps last_sector to dev_sectors - 1 without chunk
alignment, so a source stripe can map onto blocks that the next call zeroes.

Bypassing the R5_Expanded check lets async_memcpy() overwrite the zeroed
block and race with memset() or parity reconstruction, corrupting the
expansion area and parity.  Using test_bit_acquire(STRIPE_EXPANDING,
&sh2->state) or smp_rmb() before the R5_Expanded test closes this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-md-raid5-e=
xpanding-1@snowrabbit.org?part=3D1
