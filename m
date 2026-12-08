Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763714;
	b=HVjwjOIXr8+/LWZYE08OntZMhkhVl8m/H/6ubGLVWQXbONt8PtjwE1hjXG1d/vEJ9rzi
	 aFKE5OPImAxYMwv6+w1/wvGQyrruZuFYj8xBVFZ4hYjQ3zBiSEVL+Z6+pNRFvEoZrp+tu
	 8Q8uFYHZx04WhP+M7jia/TaH1emapHNm/695WSV6P9tYbWHNjVVVpwIr79yptRpcd23yg
	 bHTisrFZg6VaGOipnqjd1DkgMDpaD9nDYE4Ei6a7+uDAf6cWty7o3/JT11CHf7qweHxIQ
	 /BEcc3BtbiWSDlFv5hqv76XT1V7oR0XIGROvLRcbHShEB42Xm3M2CzrsoEKaAzuUnCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=58cK/INw8bjy3G2pYfJvzcrGbTiOzjIz4Y4S/m6P2Hw=;
	b=hh6ZzfLhT/bu2BUMWtlThn2Kda03oqC4eRqBKPEAasuDJ4jtRTzgiMUPWmrA/hkwklWm
	 PgUamU18u6lJ5FQ1p7POfVizt9rihgVzmf3M8IgsPWVCo+KOgtQFZoWPTSTeHkr7yF4+u
	 OwS9UWs2GJUYGBMPKm0lMsxQ17YdhhQvFJUjdNL5qA8z3tIHn7NXDLo+bcfv4A3PjweTg
	 zz5S4LDXW8tRYHQ2vvoY2EDWCCSt06SPqjwgRhhsTQC/kLswEsUHRwETqb9bP89zKTOaw
	 N0U+//e5KjdN/OZQzfvia4uvB/hZPq5myyX2YLZ8olImSkD0jVgv3S8zJm7fRL+knBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALUIeSme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA0A606A31D;
	Tue,  8 Dec 2026 21:01:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ALUIeSme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2FB41F0092B;
	Tue,  8 Dec 2026 21:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763713;
	bh=58cK/INw8bjy3G2pYfJvzcrGbTiOzjIz4Y4S/m6P2Hw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ALUIeSmeS3YvZfUfrbL3xgMzv3GBprkAD1BNsnfdbglap/KF8OeazF5u5hv2AeBzg
	 Yyxu5PMNJlZHaoJ88G/X3cfhGSkLvn7uLMmhMbQPkogGptl5W2wEPXaQcbZZJ/C50x
	 BrYrpsMcRZXcA9H0QF280drbKB7w//JTRW2rWapv/xgwcN3mT6ZjnVvnwUWCOM2DaU
	 4vnP6zpAzMmYx2e9/Igbta2LJQRNCG72ytalsJ9cpIydYCMyKaXa0Gm/SNGXU7evaM
	 QKQpFPDzFRmBEnuKyr+Upi6AhvSkc+0YLivKoy+twnvaiHJGt6chyjrMfVwtcka7gj
	 d59uumszmgo4w==
Message-ID: <sashiko-outbox-257465@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] md/raid5: replace async_tx with synchronous
 xor/pq operations
Reply-To: sashiko-reviews@lists.linux.dev
To: Frank.Li@oss.nxp.com, "Alasdair Kergon" <agk@redhat.com>, "Mike Snitzer" <snitzer@kernel.org>, "Mikulas
 Patocka" <mpatocka@redhat.com>, "Benjamin Marzinski" <bmarzins@redhat.com>, "Song
 Liu" <song@kernel.org>, "Yu Kuai" <yukuai@fygo.io>, "Li Nan" <magiclinan@didiglobal.com>, "Xiao
 Ni" <xiao@kernel.org>, "Dan Williams" <djbw@kernel.org>, "Herbert Xu" <herbert@gondor.apana.org.au>, "David
 S. Miller" <davem@davemloft.net>, "Jonathan Corbet" <corbet@lwn.net>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>
Cc: dm-devel@lists.linux.dev, linux-raid@vger.kernel.org, linux-crypto@vger.kernel.org, "Anatolij
 Gustschin" <agust@denx.de>, "Saeed Bishara" <saeed@marvell.com>, "Rameshwar
 Prasad Sahu" <rsahu@apm.com>, "Thomas Petazzoni" <thomas.petazzoni@free-electrons.com>, "Anup
 Patel" <anup.patel@broadcom.com>, imx@lists.linux.dev, "Frank Li" <Frank.Li@nxp.com>, Frank.Li@kernel.org
In-Reply-To: <20261208-asycn_tx_remove-v2-3-5378f7c78431@nxp.com>
References: <20261208-asycn_tx_remove-v2-0-5378f7c78431@nxp.com>
 <20261208-asycn_tx_remove-v2-3-5378f7c78431@nxp.com>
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
Date: Tue, 08 Dec 2026 21:01:52 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] md/raid5: NULL P pointer passed to raid6_gen_syndrome()
- [Critical] md/raid5: NULL source pointers passed to raid6 helpers
  instead of ZERO_PAGE
- [High] md/raid5: NULL deref via page_address() on HIGHMEM skip_copy
  bio pages
- [Low] md/raid5: commit message contradicts DROP_DST handling and raid6
  recov names
--

commit 97b0eda95ed9bb9b3cbbf9efd8381095faca241a
Author: Frank Li <Frank.Li@nxp.com>

md/raid5: replace async_tx with synchronous xor/pq operations

This commit removes async_tx usage from drivers/md/raid5.c and replaces the
parity, syndrome, recovery, and copy operations with synchronous CPU-based
equivalents.

> - async_xor_offs() DROP_DST -> xor_gen() (dest included in src ptrs)
> - async_gen_syndrome()  -> raid6_gen_syndrome()
> - async_gen_syndrome() PQ_XOR_DST -> raid6_xor_syndrome()
> - async_raid6_datap_recov() -> raid6_datap_recov()
> - async_raid6_2data_recov() -> raid6_2data_recov()

[Severity: Low]
Are these descriptions in the commit message accurate?

ops_run_prexor5() and ops_run_reconstruct5() exclude dest (entry 0) from
ptrs rather than including it, since xor_gen() computes dst ^=3D srcs[].
Also, ops_run_compute6_2() calls raid6_recov_datap() and
raid6_recov_2data(), not raid6_datap_recov() and raid6_2data_recov().

> diff --git a/drivers/md/raid5.c b/drivers/md/raid5.c
> index 3243f2168aa2f..01511bf935994 100644
> --- a/drivers/md/raid5.c
> +++ b/drivers/md/raid5.c

[ ... ]

> @@ -1698,14 +1682,19 @@ ops_run_compute6_1(struct stripe_head *sh, struct=
 raid5_percpu *percpu)
>  	if (target =3D=3D qd_idx) {
>  		count =3D set_syndrome_sources(blocks, offs, sh, SYNDROME_SRC_ALL);
>  		blocks[count] =3D NULL; /* regenerating p is not necessary */
> -		BUG_ON(blocks[count+1] !=3D dest); /* q should already be set */
> -		init_async_submit(&submit, ASYNC_TX_FENCE, NULL,
> -				  ops_complete_compute, sh,
> -				  to_addr_conv(sh, percpu, 0));
> -		tx =3D async_gen_syndrome(blocks, offs, count+2,
> -				RAID5_STRIPE_SIZE(sh->raid_conf), &submit);
> +		/* q should already be set */
> +		WARN_ON_ONCE(blocks[count + 1] !=3D dest);
> +		for (i =3D 0; i < count + 2; i++) {
> +			if (blocks[i])
> +				ptrs[i] =3D page_address(blocks[i]) + offs[i];
> +			else
> +				ptrs[i] =3D NULL;
> +		}
> +		raid6_gen_syndrome(count + 2, len, ptrs);

[Severity: Critical]
Will passing ptrs[count] =3D NULL to raid6_gen_syndrome() cause an immediate
NULL pointer dereference?

raid6_gen_syndrome() unconditionally writes P parity to ptrs[disks - 2]
without checking for NULL (async_gen_syndrome() previously substituted
pq_scribble_page when P was omitted).  Every RAID-6 single-Q reconstruction
will crash here.

ops_run_check_pq() has the same regression when validating Q
(srcs[count] =3D NULL).  While ops_run_compute6_1() can redirect P to
percpu->spare_page, ops_run_check_pq() already uses percpu->spare_page for
Q and must keep sh->dev[pd_idx].page intact, so it needs a second scratch
page.

[ ... ]

> +static void ops_run_prexor6(struct stripe_head *sh, struct raid5_percpu =
*percpu)
>  {

[ ... ]

> +	/* PQ_XOR_DST: use xor_syndrome to fold in only the changed disks */
> +	for (i =3D 0; i < count; i++) {
> +		if (blocks[i]) {
> +			if (start < 0)
> +				start =3D i;
> +			stop =3D i;
> +		}
> +		if (blocks[i])
> +			ptrs[i] =3D page_address(blocks[i]) + offs[i];
> +		else
> +			ptrs[i] =3D NULL;
> +	}
> +	/* P slot */
> +	ptrs[count] =3D blocks[count] ? page_address(blocks[count]) + offs[coun=
t] : NULL;
> +	/* Q slot */
> +	ptrs[count + 1] =3D blocks[count + 1] ?
> +			  page_address(blocks[count + 1]) + offs[count + 1] : NULL;
> +
> +	if (start >=3D 0 && raid6_can_xor_syndrome())
> +		raid6_xor_syndrome(count + 2, start, stop, len, ptrs);
> +	else
> +		raid6_gen_syndrome(count + 2, len, ptrs);

[Severity: Critical]
Can raid6_xor_syndrome() dereference a NULL slot in ptrs[] here?

raid6_xor_syndrome() reads every pointer from start through stop and
requires unchanged data slots to point to page_address(ZERO_PAGE(0)), which
do_sync_gen_syndrome() previously substituted.  A RAID-6 RMW write updating
two non-adjacent data disks leaves a NULL hole between start and stop and
crashes the kernel.

The same missing ZERO_PAGE(0) substitution in ops_run_reconstruct6(),
ops_run_compute6_1(), ops_run_compute6_2(), and ops_run_check_pq() also
crashes on DDF-layout RAID-6 arrays, where raid6_idx_to_slot() leaves NULL
holes in the data slots for P and Q.

[ ... ]

> @@ -2113,45 +2116,58 @@ ops_run_reconstruct5(struct stripe_head *sh, stru=
ct raid5_percpu *percpu,

[ ... ]

> +	{
> +		void **ptrs =3D (void **)xor_srcs;
> +		void *dst =3D page_address(xor_dest) + off_dest;
> +
> +		if (unlikely(count =3D=3D 1)) {
> +			/*
> +			 * With prexor the only source is the destination
> +			 * itself, so there is nothing to do.
> +			 */
> +			if (!prexor)
> +				memcpy(dst, page_address(xor_srcs[0]) + off_srcs[0], len);

[Severity: High]
Can page_address(xor_srcs[0]) return NULL here when skip_copy is enabled on
a CONFIG_HIGHMEM kernel?

sync_copy_data() aliases a full-stripe bio_page directly into dev->page
without checking !PageHighMem(bio_page).  On a 2-disk RAID-4/5 array
(count =3D=3D 1), async_memcpy() previously used kmap_atomic() and handled
highmem pages safely, whereas page_address() returns NULL and triggers a
NULL pointer dereference.

Guarding the skip_copy alias in sync_copy_data() with
!PageHighMem(bio_page) or mapping xor_srcs[0] with kmap_local_page() avoids
the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-asycn_tx_r=
emove-v2-0-5378f7c78431@nxp.com?part=3D3
