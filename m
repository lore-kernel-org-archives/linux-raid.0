Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966662;
	b=0a32gW4WJAvw7f2olEfkkngo437kBuPmHZ/py3EzMJg+I63ssnFX/9sbCkTNKyQpVBWT
	 gccXJZ0FDlfNGJxR0/HR/fMiMnQvEajsFBKIXxx0TKszZpAhIP6AJv37CILQat9/LIjIM
	 bHH7OHXU2wvbYSiSCl7I/oZno7rZp6/9KQeh0x/xfv/aW/Kk9DhuhXrXJp15miZHBGeJG
	 qMIHMR3Dj4MQOZZ1y+fc42sy0q0Z0WMuo/yCPre6SLp4A66lVA3EGack/wg691eDXD1d0
	 B44fjG23LKGmoxkykN2KueDzS7XMvEjzSvmGwY2DDlkgX0dAt/M1VEaJRGe4X1QWz2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966662;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
	b=ck52MCc7uy0ahi8O0RZGDb+LYkgGVcndniTAjJ0a+spC0gy39Ijf4da7Bbmcc/9pg+9m
	 LLmi5c5uO6l0NgK3HVAqEws1hvCwBGAeYEFKAmhY0FIHbeIW8mICn8xw/8TECi5niVH9k
	 Gw3NqPlktbq2zBrCruv2oPe6smEPkdFhn6kbd88IU1q7u4b9mejUD8+7JpKKKdOAMknyt
	 aiD3VPtiDDMxd1hEQMd/s5pENPLxATj6Tbv2Ry7PsdhJ2898NgBDsRCcgYxGgXp5IKjNh
	 Kk7V3oOTmA/l0MVY2mQPByU89YLQtQXmLe5Er+zRU5tnnSppS3JHakqhuXbYJcXW5ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZIXzu71;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048D7606A323
	for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 15:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048D7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UZIXzu71
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d6deecef6so98293761cf.2
        for <linux-raid@vger.kernel.org>; Sun, 29 Nov 2026 07:37:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795966660; cv=none;
        d=google.com; s=arc-20260327;
        b=sxR9nZ3T1cjYgNmcVnPDSEew+yZNQ6jps5vt3wt+uKwcmCycFF6PO+prlGTiemWjAq
         1uUtjtWHe0tz/svpFvLhyGHj4BgVSfi8MOAxeLNUPPNYxc1z/fFWnbKZKd+BQLHuPIf9
         05NZXi5q9rxQmUWuTmN+LcYXFWyxUfqnxp3RXjenfzzgtLwAT91VHZwGlX4mC33ngS0U
         7yWvmBg94z/pwqOAKblpUma+PmyY5yBv71jiq/Qd+aRTerri/j2jA57R1DNJk26RJzOx
         fN6vGDZGpRtvBhuDgJ6wGCJXruHn3q4eJFQmWO32kK7Om6wIWRNPpQn+1nWdhKXpD+XJ
         5OcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:references
         :in-reply-to:from:mime-version:dkim-signature;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        fh=nueMVUeRsQr21+hFvMkyVmmJHG6pnRHnZaf8ngBfn00=;
        b=l1vhSwmCAe63e0YkTnKhfWHSlTnV2wrhDapaoWwskv8xQXKwYyetA7RDn+6tQ35HWo
         oQZN8SVcALB+Bb1ixvR8LNcNhMbjNwl6f3hOUqRuJY8fTNfhoF4/syfqIDidVgWBs7VD
         lsnqNHJhVqKYI9fIYvMwfK9Ku5c2V4xFuCLPgbVuXkWRNcEkPtoofxVzaN4LX7YcM3Z9
         y2TZDSQIiIx3yNVmEkM5BrdWq1OjkzLfmXfw6fG6S58y0+1GWSuuao5R+VpPBMrjexjI
         xE5j0czMvbX86JeIEeeHLjFfjUeX7ras7kKwDYTiMASUbkeKxahprLYP496b6LoTbwvZ
         8meA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795966660; x=1796571460; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        b=UZIXzu71EvRm4VHI1UqyrtmoTS1zB6+keKKjBlPsOHsSi8TGF4J38u13K/otcqHmAZ
         aNbFa3YOsd4YYQPpB8vDX+NXDGJiMpWDn7/3NSXjHJFc6PPoK5B39uw7QZhEGxQG9SY6
         hFbZGcdy0uLpORdh4KpSv0wHinUflFnvFe4D5Zuv6iw/JYrmoIn8IOcM8vC+CvOmRwE/
         wUAVzL5csZ81B3MchH/7xqq4ixyyZAjg4ZJxNcedt6qMqCMS2RLUBnWlHcAFwEwxP8BV
         QZ9fRyAqjVPwZP3LzdxBZWrnXMvQKfULOUmNp1VWMGq6H1XP56FEZl7qIVtzBXSxUCW4
         7zkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795966660; x=1796571460;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:references:in-reply-to:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BhAkXuj9laPqPB48q86zjIK9Xa97IKoG7aVrX3Jgeos=;
        b=UY3oaoLmBQ94bazFZ9d7dLWIXReGonURnjd8ov0TZgnVn85b1KQcSwcjcB28WIIsTA
         DCf47BSrzSMC2eFwMMOgfOg5HcTfB4abtdz3nZ7modrDn+64P8dC4k3x5UTPXbKgOc1K
         K9KiG8Hotu9JW5wAnwxO4hWYU36j7HONivYU8cYiV29e5A0J4xUIkto4U9p4j7IceiZm
         vIKGDivpBbI/Ti06huufFjBlcqgdq5GJ//5qlk3VRs49VRytW1O9NMLAuj1f1/vmc4zF
         JqcFpBchQaaQqQhDhpXB4oNjF7VEFbB9JAwUyF3aKmXTSk5oFHZ9JTAnms+HZe+MQWsP
         D9qw==
X-Forwarded-Encrypted: i=1; AL+hErGEs3AZmj7EiRGrwGbgx5WnhWEBXNSyUq+iA7ZR0SXyPv/MUzCX6jZoWlI9KGQySUFofHuj9m4T9ELg@vger.kernel.org
X-Gm-Message-State: APuU4Z9RuZDCpEwGguMkkLz7YNLhTN8i4WAeDR7E6/Wvr3Dh/z4mXzz9
	h/bBHsr7OhteH+jN0vfhXdwbp0YKbUYnfDJFMgTXPc3UMSTZWvWwSJBPL+fGULqCD5S6ppRA3Xe
	iOLbWjkxOPBHF0X6XcAW8a/aBmdtNx4s=
X-Gm-Gg: AZFdTZd6F5I7P7X6pQCyciZ9da2D90U/B2x4NN9Vq3vq+lsw0fHqQdvsWeQK1ZLHqh6
	UcHwTrIea/L1tlO7XMP/T6SgPpJuStMbKZRV0Fam0C0bOTGRmkbx3ZMQW81wxLaNmfrCTOZb3sa
	A23kwzSF1KgoFBOqeGr/EwCOEQSqNBSQVC5AO5fETfI3dyMiiW536Cs1f7O/yrlRrBYS+uhEXqo
	OYlS9Owe07Fw25prv8WAEdgTfwabesnVUyyWweatapL+Zud+KmXgGYklJqCVg+zuj0+f+mS79tD
	o6fPJ3jei9ouFIfLcUzjsKcNN4uNmyogHzK7vZrU166GXRPBf8Wwwydi4ECLUDjDkKfZDbOS9Xg
	hJ6rynA3R6E5GV5MXpQL8UwQ1DkOedDOOuXk=
X-Received: by 2002:ac8:5fd1:0:b0:535:70b4:3f7c with SMTP id
 d75a77b69052e-55d76ac5d1emr558112211cf.66.1795966658971; Sun, 29 Nov 2026
 07:37:38 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 10:37:38 -0500
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: nenkov2004@gmail.com
In-Reply-To: <38e795e8-9c96-43b0-b1c7-d473f6519b83@fygo.io>
References: <4d13edef-f454-437b-8910-3a905697303e@fygo.io> <20261120111757.4705-1-nenkov2004@gmail.com>
 <20261120111757.4705-2-nenkov2004@gmail.com> <38e795e8-9c96-43b0-b1c7-d473f6519b83@fygo.io>
Date: Sun, 29 Nov 2026 10:37:38 -0500
X-Gm-Features: Aa3M54pE_ewnQ1mMwB4ZHTHUhiSCabxjsWtA2-6NgJwB6onmkfAoM9Q4AKPFT58
Message-ID: <CAO7_G+xnh4AGdYNM-a7dyYh6LmRtBoSGvgo_pKiZ76cDbP2ddA@mail.gmail.com>
Subject: [PATCH v3] dm raid: Clear MD_RECOVERY_WAIT on reshape setup failure
To: yukuai@fygo.io, linux-raid@vger.kernel.org, song@kernel.org
Cc: dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	magiclinan@didiglobal.com, xiao@kernel.org, neil@brown.name, agk@redhat.com, 
	snitzer@kernel.org, mpatocka@redhat.com, bmarzins@redhat.com, 
	syzbot+8b22a0459202f76b4096@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: Hristos Nenkov <nenkov2004@gmail.com>

rs_start_reshape() sets MD_RECOVERY_WAIT to keep the sync thread
from running before the table reload. If setup, check_reshape() or
start_reshape() fails, raid_preresume() logs the error and continues
without a reshape. There is no reshape-related table reload to wait for.

Clear MD_RECOVERY_WAIT on those error paths. Keep the bit set when
reshape setup succeeds.

Fixes: 644e2537fdc7 ("dm raid: fix stripe adding reshape deadlock")
Suggested-by: Yu Kuai <yukuai@fygo.io>
Link: https://lore.kernel.org/r/4d13edef-f454-437b-8910-3a905697303e@fygo.i=
o
Reviewed-by: Yu Kuai <yukuai@fygo.io>
Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
---
Changes in v3:
- Add the Fixes and Reviewed-by trailers from Yu Kuai's review.
- Resend only the dm-raid patch. Yu Kuai has applied the RAID10 patch.

 drivers/md/dm-raid.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
index ac019a0f5..e132951f3 100644
--- a/drivers/md/dm-raid.c
+++ b/drivers/md/dm-raid.c
@@ -4004,7 +4004,7 @@ static int rs_start_reshape(struct raid_set *rs)

 	r =3D rs_setup_reshape(rs);
 	if (r)
-		return r;
+		goto clear_recovery_wait;

 	/*
 	 * Check any reshape constraints enforced by the personalility
@@ -4014,7 +4014,7 @@ static int rs_start_reshape(struct raid_set *rs)
 	r =3D pers->check_reshape(mddev);
 	if (r) {
 		rs->ti->error =3D "pers->check_reshape() failed";
-		return r;
+		goto clear_recovery_wait;
 	}

 	/*
@@ -4025,7 +4025,7 @@ static int rs_start_reshape(struct raid_set *rs)
 		r =3D pers->start_reshape(mddev);
 		if (r) {
 			rs->ti->error =3D "pers->start_reshape() failed";
-			return r;
+			goto clear_recovery_wait;
 		}
 	}

@@ -4037,6 +4037,10 @@ static int rs_start_reshape(struct raid_set *rs)
 	rs_update_sbs(rs);

 	return 0;
+
+clear_recovery_wait:
+	clear_bit(MD_RECOVERY_WAIT, &mddev->recovery);
+	return r;
 }

 static int raid_preresume(struct dm_target *ti)


On Sun, 29 Nov 2026 15:15:54 +0800, yu kuai <yukuai@fygo.io> wrote:
> =E5=9C=A8 2026/11/20 19:17, nenkov2004@gmail.com =E5=86=99=E9=81=93:
>
> > From: Hristos Nenkov <nenkov2004@gmail.com>
> >
> > rs_start_reshape() sets MD_RECOVERY_WAIT to keep the sync thread
> > from running before the table reload. If setup, check_reshape() or
> > start_reshape() fails, raid_preresume() logs the error and continues
> > without a reshape. There is no reshape-related table reload to wait for=
.
> >
> > Clear MD_RECOVERY_WAIT on those error paths. Keep the bit set when
> > reshape setup succeeds.
> >
> > Suggested-by: Yu Kuai <yukuai@fygo.io>
> > Link: https://lore.kernel.org/r/4d13edef-f454-437b-8910-3a905697303e@fy=
go.io
> > Signed-off-by: Hristos Nenkov <nenkov2004@gmail.com>
>
> With following tag:
> Fixes: 644e2537fdc7 ("dm raid: fix stripe adding reshape deadlock")
>
> Reviewed-by: Yu Kuai <yukuai@fygo.io>
>
> > ---
> >   drivers/md/dm-raid.c | 10 +++++++---
> >   1 file changed, 7 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/md/dm-raid.c b/drivers/md/dm-raid.c
> > index ac019a0f5..e132951f3 100644
> > --- a/drivers/md/dm-raid.c
> > +++ b/drivers/md/dm-raid.c
> > @@ -4004,7 +4004,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >
> >   	r =3D rs_setup_reshape(rs);
> >   	if (r)
> > -		return r;
> > +		goto clear_recovery_wait;
> >
> >   	/*
> >   	 * Check any reshape constraints enforced by the personalility
> > @@ -4014,7 +4014,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >   	r =3D pers->check_reshape(mddev);
> >   	if (r) {
> >   		rs->ti->error =3D "pers->check_reshape() failed";
> > -		return r;
> > +		goto clear_recovery_wait;
> >   	}
> >
> >   	/*
> > @@ -4025,7 +4025,7 @@ static int rs_start_reshape(struct raid_set *rs)
> >   		r =3D pers->start_reshape(mddev);
> >   		if (r) {
> >   			rs->ti->error =3D "pers->start_reshape() failed";
> > -			return r;
> > +			goto clear_recovery_wait;
> >   		}
> >   	}
> >
> > @@ -4037,6 +4037,10 @@ static int rs_start_reshape(struct raid_set *rs)
> >   	rs_update_sbs(rs);
> >
> >   	return 0;
> > +
> > +clear_recovery_wait:
> > +	clear_bit(MD_RECOVERY_WAIT, &mddev->recovery);
> > +	return r;
> >   }
> >
> >   static int raid_preresume(struct dm_target *ti)
>
> --
> Thanks,
> Kuai
