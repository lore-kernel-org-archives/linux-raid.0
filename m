Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264848;
	b=UTyDc5Oj/6iIM3RA/Dp3VpUi/LrtBdoXO6ck08VdYBZAhoanErLVrTHlMGhFBBaehRL4
	 vBkPW7TwBO1b/ksTc2drdqnsTTV5r4gkOA2mJI4hYotRWdqs6TbzmY2iFvZsy5/y4BKN5
	 kSvtPmQF3/EBKoEHrP6ihN8EPM9YExuE++bIo/YPawtNZvDyWV9fyZgrDPjEd6gmTIWL6
	 V6sg7ZY+LmP38NBO+RrnOAcDFjOGgIaSvB0Cbl1NyP729Q9nc7Z1CclGHxkf+3IOFKQPm
	 7twhiNd3BDg1rI3WTphCtVILKmO/KiBaQIydJ0WXAT1tnM4bnjrCTuoJhfUPbSR4UfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
	b=ZtYayEdTM/ZEkj9XC1YaCkAnQt4TfPk9Imf0c4P0umxxtjY7DjysdCy8YcVtyPOui8rL
	 z20Pwzg6dNc1TA6XkxYx/9IVs0CREoVpDxUQ3nN7uTeVUSKGT4gkQqO8EWhDEpxVnFWVc
	 s114b7Qm7Wr7mCSL0IRWo+z/k6R+cDnJ1gQ8z+cyxcTRAXl9hoeKw4zYYF86pYkZCtzKI
	 CXaN6QbbGdjP+PXq+RQCXd7TE2myIZETiqwn04vryKJyUYgeWmjaS1rwswGZCQa1bn5yT
	 maAmYeMgpuTbQQR+Q77SoO0BD25ug3JVHvN302pmwXyTDmUXP5lt1FD1ixejoQZ8z7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMD6PbrY;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4571F606A329
	for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 16:14:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4571F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JMD6PbrY
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so7596003eec.1
        for <linux-raid@vger.kernel.org>; Mon, 14 Dec 2026 08:14:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264847; x=1797869647; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
        b=JMD6PbrYmTicMiYV74GBLoOX2GRDmLfxb7aWjzsLjauQvvPwrmDNau/xMF1wAyHci5
         HhOuCvTmqUMJ3kGbq1bWD9IFpzA7BDyFN0T4G0+IpXJdqm+q7jfmP5nLTMgjAkjxWa43
         Tp7CKW1YzgqjWSfI3q7y2Y8gLji18HIkt/REtizpraTE/+nOVjJ1RlLxDWNvbOKEmVqt
         aMCa6D9ZV189coD0ryzamcXB+ZNIfgAO73OmCggWb87UVA/G7/pJblk1CRuUFBKuwh+j
         ikYV+OgXhlUAKqX24aBaLFklEKk7mEzIyiY1mp1JmxHBm4O2knuSzUxsoDSJuRGAferE
         DLSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264847; x=1797869647;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FO23MQxCV3KMVQ1uzbRD1uE0h34yV+dwQsx1G3iQcZA=;
        b=ijo56oscNu9ph1lCbbe4srjqkJn2jnlFzKUIvxKJ26SBD1IdgcMzSNxiOmnn6ekCxU
         pH3nxoy5B6/uLVzOQ74ETDEtNvcyJiR0YAqIT7cIa/YGyZx3pNpLcnIzrYSx78uNrmaT
         VZo/1T8EYrwePrmS3uAFu8clAlghlKSg6A0XjnMbOP1UnPUTsBBmNVwBcQQmr0/aoD4i
         G5hdDBf8JmIm9G1S7Q5mnZUOPqcXcWUe9VotrZONX3DJ9eCSFi1/EguBETj2EqDZr3U0
         fb5ltjMku7XhM3FNq1ScH1MXoqMzMsxxxsHf4qrMTpg7FV8dhDQ0Q7mM3nKJ978K9bgq
         Cmkw==
X-Forwarded-Encrypted: i=1; AL+hErEKQuD45bZ8dHo1Enj5rwZ8oJbsxsQT50sLTWfPP/YChV5KiE2vDIAJcNMsh9ePqKZyS6fWlvd/7xIs@vger.kernel.org
X-Gm-Message-State: APuU4Z/kdOuYEc0DszptJWgUeM/MRtvK0c6ozZ0YcIPOiRSfGqmllcpc
	Ro8mVU902me8OUE+O3sepy6z4q0+XkT1HaEX5SmWpMNbrG1A1tPOseAs
X-Gm-Gg: AZFdTZeWdS8R7zqRFZnlQndsCbM4+NcJktlZW8PImqFby89G8Zu9qRR8HF/ZS/IiqAT
	8bi1W+WAzDwygKuCGWN6JEePLDYswpT+tINjATnqK967zprF39kaQaKGKu7Qf1XHsGlI2jgut+w
	VKzBd8VIbo6IkhLNJNnqSfpdtMs65Vx49E0lQog7zEpoUrNSfD5zCQoRWmKDs2Dvc3M4qv+PVOj
	W8TE8RGyDY3PGMfSXLOCs/YG2VGMYThLrysIaN8MDNqqo/uNAI5HsiLKbFjg3Jh8WMmLqoEEFuS
	jGPQbuaa/erWKN2+rVxr1mP1QpvnzSBUanhoTFfqXQ0pf0ihQv+5Nss39jWxZ4GohOtv+XiCBQh
	Fy6Q7kjQ5sSJ7dcaTNuHOPrhHlQm25xKSJaVxrfg4KjOgEt38kEfD+IGaN9jhV34nEoH9acyV6P
	HaqyfuuPdiCyQWXIx57op/xYmNGJaAeNA3x/+ENXXBdMz13O2rd1wqWtXdEMctoGqR5JU7SvSW9
	O/502H5EFtmBGLIJFlZAfXBBIpLFt9q6/YybXNA0p0lL7ZokXgG7s/QZPVcdf/i7d1KEfI=
X-Received: by 2002:a05:7300:80d6:b0:385:c28b:a4d5 with SMTP id 5a478bee46e88-389fc9372a7mr9479870eec.17.1797264847306;
        Mon, 14 Dec 2026 08:14:07 -0800 (PST)
Received: from [172.21.0.2] (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758e914sm31885996eec.4.2026.12.14.08.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:06 -0800 (PST)
Date: Mon, 14 Dec 2026 08:14:06 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>,
 Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>,
 NeilBrown <neilb@suse.de>, linux-raid@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] md: serialize SET_DISK_FAULTY with STOP_ARRAY
In-Reply-To: <20261214093309.1219-1-zhaimingbing@cmss.chinamobile.com>
References: <179607220165.564818.9943258872613147725@gmail.com>
 <20261214093309.1219-1-zhaimingbing@cmss.chinamobile.com>
Message-ID: <179726107515.3891226.16496708590243233858@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Mingbing,

On Mon, 14 Dec 2026 17:33:08 +0800, Mingbing Zhai wrote:
> Kyuwon, a run of your reproducer with this applied would be a
> welcome Tested-by.

Thanks for the fix. With this patch applied on v7.4-rc7 (commit
0c2bc7e77f8a), our reproducer no longer triggers the NULL pointer
dereference in md_error(), while the unpatched v7.4-rc7 still oopses there.

Tested-by: Kyuwon Cho <kyuwoncho18@gmail.com>

Thanks,
Kyuwon
