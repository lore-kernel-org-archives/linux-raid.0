Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407761;
	b=vrybOsZ6fhmRK7KBwpybbQPtQDYps23QqFJhANh3t3sMfyiH0prK/ERJhtV1KVWvhzVG
	 vPZoK1aRmVCMW+CeU8GlfGrjWML6FppCH+EH/0IruAAneIAnnZ7vukTMJsZW1vdUudY88
	 CECusDuzutm4xYEPYC57kb4BzL1vUSxMkzxIgrjWF02C9f0+HiPs/1f7OGa3/x4zvjGSp
	 aZQZVMFKMnKEofqN+yoYAef37wlhXXGiiqdFyxtNvzPurRGgC7bEm5IFOV7HLN7iCiDnr
	 EhNpo3hJfbrjPb+qmUHZj8yVA4rRIzytD7WLzhKnQDxtUBPdIsNv0FjhzkVcgDhNZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=MVseN2HPbc7Ogu505T4RM6QyAO5nYaGLsQQivc89nFA=;
	b=vYhT0lYZz1QJI2YbAtLhv0jlx7SKWlmwtvOYcSVxXdD/40jVRitFN+3sIC1iFq9AjdDX
	 x9aU9QVH1B99H6xQE16BApw99vnf9de6VuMTC3WRueliA5Fa+H/EWI0YSS05+xx71skrf
	 2u64maM05xyyLINGmVnGny81UTU9WLLuLWQXAW0ME50UZH3VFeH3EIfXJZnwblJtfGXVu
	 8YMVRA0z/FXHa5BPaozzKQ5+RTMsyZZJ4CIklk1PlCUtUUiysY/8pwk9HnndvDoRIqFct
	 H6eEk9JW/xy0C/oSER7i0jUTZtZwehw5Ne2TbvlI+5/5u+jCrQqk5krVGTJLorDQWCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGJJccNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19534606B01D
	for <linux-raid@vger.kernel.org>; Fri,  4 Dec 2026 18:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGJJccNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C63B1F00A12;
	Fri,  4 Dec 2026 18:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796407760;
	bh=MVseN2HPbc7Ogu505T4RM6QyAO5nYaGLsQQivc89nFA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RGJJccNwRQMjGgHx896B+0lisRSbiKie6DEbbDmj3flf4G4m7LOOHiPskd6PU+Sda
	 +jkg00CpAvdF0RvSo3ONJe7pCycm2TYmP4aWuE75CDR8ndA1SXdn1LWE91dh6q/aj1
	 ZUFS5XTZDDFrKUBYNaxdJjUXKdrgseRAc15mL0Zp48am6w68fl4NMUsz4M/UcSUmkq
	 Xw0AzAsqr3Fh28jV9McF00KDJNcINjOl4JA0gwXKnWu6NzAbQfq2jYIuPIY1ErbE5s
	 eEkGfBX7j2u9IUqiwA33sNfkN7kXoNkw5n/LSYyIqBe6hagim1KDxE3eEHo0xHna7S
	 a6HBBkYtI/w5Q==
Message-ID: <sashiko-outbox-250383@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND 3/3] md/raid10: keep look-ahead bitmap chunks
 when resync is interrupted
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Hagberg" <ehagberg@janestreet.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20261204174621.3475573-4-ehagberg@janestreet.com>
References: <20261130193139.1401044-1-ehagberg@janestreet.com>
 <20261204174621.3475573-1-ehagberg@janestreet.com>
 <20261204174621.3475573-4-ehagberg@janestreet.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 18:09:19 +0000
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] md/raid10: work around md-bitmap look-ahead abort outside
  bitmap_ops
--

commit 2f5ce3b658bf9a2eba7806615e7dfc7c6a6d52dd
Author: Jason Chu <jaschu@janestreet.com>

md/raid10: keep look-ahead bitmap chunks when resync is interrupted

This commit updates raid10_sync_request() so that an aborted resync with
the classic bitmap re-arms in-progress bitmap chunks from curr_resync
onward via raid10_abort_sync_bitmap() before calling close_sync().

> diff --git a/drivers/md/raid10.c b/drivers/md/raid10.c
> index e42abe747d81b..2de4ec14e32f7 100644
> --- a/drivers/md/raid10.c
> +++ b/drivers/md/raid10.c

[ ... ]

> @@ -3236,6 +3242,19 @@ static sector_t raid10_sync_request(struct mddev *=
mddev, sector_t sector_nr,
>  			 * still have copies outstanding.
>  			 */
>  			raid10_abort_sync_bitmap(mddev, 0);
> +		} else if (aborted && raid10_classic_bitmap(mddev)) {
> +			sector_t start =3D mddev->curr_resync;
> +
> +			/* An MD_RESYNC_* marker, or within the first sectors. */
> +			if (start <=3D MD_RESYNC_ACTIVE)
> +				start =3D 0;
> +			/*
> +			 * All resync I/O below curr_resync has completed.
> +			 * Re-arm the look-ahead from there, then close the
> +			 * chunks behind it as a completed sync would.
> +			 */
> +			raid10_abort_sync_bitmap(mddev, start);
> +			mddev->bitmap_ops->close_sync(mddev);
>  		} else if (md_bitmap_enabled(mddev, false)) {
>  			mddev->bitmap_ops->close_sync(mddev);
>  		}

[Severity: Low]
Should this look-ahead abort handling live behind struct bitmap_operations
in drivers/md/md-bitmap.c instead of extending the raid10-local workaround?

Unlike recovery geometry, the look-ahead behavior comes from
bitmap_start_sync() in md-bitmap.c itself.  Handling it here couples a
second path in raid10_sync_request() to classic-bitmap internals via
raid10_classic_bitmap() and raid10_abort_sync_bitmap().

In particular, raid10.c checks bitmap_id =3D=3D ID_BITMAP, relies on
bitmap_info.chunksize, and probes sector - 1 for md_bitmap_get_counter()'s
hijacked two-counter pages.  An aborted resync also walks the bitmap
counters twice via raid10_abort_sync_bitmap() and close_sync().

Extending struct bitmap_operations with an abort/close boundary would let
md-bitmap.c close [0, start) and re-arm [start, limit) in a single pass
with direct access to bitmap->counts and bp[page].hijacked, without
leaking classic-bitmap details into raid10.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204174621.3475=
573-1-ehagberg@janestreet.com?part=3D3
