Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798794930;
	b=ERcXmlU7pTyPcHW0/pGARnJ4BuiC3ZrrmqLqaqRKNuDvhK11pi8KFEYQvCnSdA+VSXC+
	 No4cMO0IbggVXQ8HJSWbRj1h8/3V399jaVYDKAtZvJ3JcxzVLfaMS1a4su9o/OVhb0txG
	 obnsZHAhyx/fI+h7FJKbeOi/Wefl55kt8Wthn+ExTYqBTWSInqmdPEi6PY1/Fv6jjNUW1
	 nnFnpGWCA2nAFNFVNLR5WKFeN75m450uQ0Ua0OZnoC91Gzz7e94Vf6hAbzRb3lQn4LNfR
	 zFrruUa5GX5fCHj3n0UWwkU5zrxw/9sBoAnUmQ7Jg3go9uOCcRky+PWTUsh9f2TkohQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798794930;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cMPZnky+uMns6K0M1ZiRndKY8DzZvM5azAqk5JpRepk=;
	b=GtT8IN+Es4w1BWXRYJOM5gH3LdNFvey730YvpIKzfo+2yLvm08+/dVAL06ot482Wu06g
	 M1hxtNQBo1dJjXcDSzc7ClUqGrdT2iXJMfByQSDWa/s+vu/6taGnBDURR+EYaghi8czu+
	 8H8cT3z8eibE7Z2md+Gtr8PCdkG2w6FW/eym5cCvsChKtcYUpJxiASybSI43AVPjtkIyE
	 TO1gD6mqUyiI/0fSraaypoTgrmD2DU/Q7D1JUbvVlpsVr+Lgynno6UrNsQkrzGdIr0EWU
	 p2/0EONFAJTc+C6irS/fY3SC1OLYtZgkmH8wgKvF3uFCade3juqFl0VNwTjJ3UrUyVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxFtIFd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B42606A31F
	for <linux-raid@vger.kernel.org>; Fri,  1 Jan 2027 09:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIxFtIFd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEAA41F000C4;
	Fri,  1 Jan 2027 09:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798794930;
	bh=cMPZnky+uMns6K0M1ZiRndKY8DzZvM5azAqk5JpRepk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RIxFtIFd1cDCylZ7Y3DYDhnjNgqBv8vA2IPLererR9KskuldHMbhXf7gbhGA5mcy4
	 yPh5zbkA/krABLU60AgTuAWZ+ziLO1qbcVdxyI+OIWjlx1I21rQBa5HHcjgLYBzzMO
	 ajg44oEZTyOWIcg/+W2+6O++hI5VmlzJh7Tdqj+123Gew1reTVoaMg3kQOl5k/cHkC
	 +e6hcHiUKdsVwg18u0dEAGYZkzgyNstdTf7mPfHFeWkz2RO+mz0W1yjlumbNXdqzyI
	 d1hjDmDaStgzpBkRbVPWcoJGXCyG6rFlWWN61iBCdNODEr1258BeOSc3gCU6ZtVzSK
	 wVkxkh1PW9jNw==
Message-ID: <sashiko-outbox-294614@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] md: move the bad block log when a v1.0 superblock
 moves
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prapti Patra" <prpatra1782@gmail.com>
Cc: linux-raid@vger.kernel.org, yukuai@fygo.io
In-Reply-To: <20270101085801.28026-1-prpatra1782@gmail.com>
References: <20270101085801.28026-1-prpatra1782@gmail.com>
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
Date: Fri, 01 Jan 2027 09:15:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] md: super_1_rdev_size_change() ignores bad block log write
  failure
--

commit ad13676cc5534accb3d73311f5e4b7efd43b6971
Author: Prapti Patra <prpatra1782@gmail.com>

md: move the bad block log when a v1.0 superblock moves

This commit writes the bad block log to its new offset relative to
rdev->sb_start before writing the relocated v1.0 superblock in
super_1_rdev_size_change().

> diff --git a/drivers/md/md.c b/drivers/md/md.c
> index 73fe58cf261b8..6a4aed960b981 100644
> --- a/drivers/md/md.c
> +++ b/drivers/md/md.c

[ ... ]

> @@ -2507,6 +2509,20 @@ super_1_rdev_size_change(struct md_rdev *rdev, sec=
tor_t num_sectors)
>  		rdev->sb_start =3D sb_start;
>  	}
>  	sb =3D page_address(rdev->sb_page);
> +	if (rdev->sb_start !=3D old_sb_start &&
> +	    (le32_to_cpu(sb->feature_map) & MD_FEATURE_BAD_BLOCKS)) {
> +		/*
> +		 * The bad block log is located relative to the superblock, so
> +		 * it has to move too.  Write it before the superblock that
> +		 * will refer to it.
> +		 */
> +		do {
> +			md_write_metadata(rdev->mddev, rdev, rdev->sb_start +
> +					  (s32)le32_to_cpu(sb->bblog_offset),
> +					  le16_to_cpu(sb->bblog_size) << 9,
> +					  rdev->bb_page, 0);
> +		} while (md_super_wait(rdev->mddev) < 0);
> +	}
>  	sb->data_size =3D cpu_to_le64(num_sectors);
>  	sb->super_offset =3D cpu_to_le64(rdev->sb_start);
>  	sb->sb_csum =3D calc_sb_1_csum(sb);

[Severity: Medium]
Can this write the relocated superblock even if writing rdev->bb_page
failed?

md_super_wait() only returns -EAGAIN when super_written() sets
MD_SB_NEED_REWRITE on a failfast retry.  On a non-failfast write error or
after that retry fails, md_super_wait() returns 0 with no error indication.

On the last In_sync leg of a RAID1 without MD_FAILLAST_DEV, raid1_error()
sets MD_BROKEN without marking rdev Faulty, so the superblock write still
runs.  If that write succeeds, the new superblock references an unwritten
bad block log, which corrupts or rejects the device on next assembly.

Even when md_error() marks rdev Faulty, super_1_rdev_size_change() still
leaves rdev->sb_start and rdev->sb_page modified and returns num_sectors,
so rdev_size_store() updates rdev->sectors and reports success.  Should
this detect a failed log write and restore rdev->sb_start, returning 0?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101085801.2802=
6-1-prpatra1782@gmail.com?part=3D1
