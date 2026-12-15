Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366945;
	b=F90R/ZydtZyeD/mF1vfGWihlxqRgn8E2CJFeeEZQA8DJsUpVhniwNl3FiFHmCJ/BPZp0
	 hC1wlFv2uKBgmaG1+HZCzQeImutqnWkfGrZ/XFqXx5ASxJ1I2OUXNWPd5rWgLS0+P1FZ8
	 efiBzJ8sttRkG1kq9hcYPG8ORWs5dEwkQAf1MCWGEqDIqCM9+g5IOrp9v5HxtDHAwhv/V
	 /TDE0GMGXDV/dI4o/rbeILn9g65PavZk0vn4nCzwEONQmtlYcjRQT94YNW0a07vpBniM5
	 v6sLxlpvQ4JvjjN6yk9m67OjGlvaisqEIOnNsTWGXVQ6THpmonYD9adrME9apR1ZXGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=inaU/3n6LuwjzpUP847X8ctS/aEt3E+YhfqSxFTGrvQ=;
	b=Vn5FxmFD0KeF0xWCsrY2nDWutaciNlh+A4Sv1D0jgAKYrbrQRISgTlKMeDeZXzYhzPtn
	 wyYH9w9SZ1iy0yWjbZ5y0FxnVPLRJFyRBzJkuhKgDzPi4kMb06672JAxGLs3I787btwRm
	 Gfl52PLRAzCh7DJ7Skz6Q0xPStcNxxq7ltsfRP98jM0nbMSXZmpevr8wirf7V4UvDKP6s
	 ULWXkL4L8GPh+liBsKjQn65Kr8/FStyKb6kQBTCEBYm4HSJaZ4je1lFoAHos0OAN+vP2a
	 1PIj6CTjtEdoEwkYYXoJJWcuR7GQwL2PMRCYvxtMXrNMpm34GXgW4Vov3ufArJqYoxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADqkLeBI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 359C7606A32E;
	Tue, 15 Dec 2026 20:35:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADqkLeBI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60C2D1F01568;
	Tue, 15 Dec 2026 20:35:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366945;
	bh=inaU/3n6LuwjzpUP847X8ctS/aEt3E+YhfqSxFTGrvQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ADqkLeBIwLCanbHOHvXTz5Xd6TAF5rS74j+9B29bOVwUa4gwIEv3BbDVfeoZD7MAF
	 z9CMI8QyuL+NkJtO1l4fFfPa0Clzm2LSE/yl6Yt5SllBLQqNwZkhZufgVigFlQJHsB
	 Sms/vJg4VTa8QuSn+LatV23Crk4YGSrrv4qG1C01MuABifweT5jmv2SrtzqcBM6Wul
	 Ct18FOxHs4ITyX7f634WR10h8MZpOqLvLoARQkOmwbfl+IhQgQxnwV0jrcbxGtAIOS
	 +VkTIDNCTtgFQiTbZvAyj3OUu3mCQ6AmEEAasvoPrmLSaQ/BvQ/YEy3mx4Pq6kw1z8
	 rmu1yVyzxex1Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Song Liu <song@kernel.org>,
	Yu Kuai <yukuai@fygo.io>,
	Yu Kuai <yukuai@fnnas.com>,
	Xiao Ni <xiao@kernel.org>,
	Li Nan <magiclinan@didiglobal.com>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Alasdair Kergon <agk@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	joseph.qi@linux.alibaba.com,
	linux-raid@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Yunye Zhao <yunye.zhao@linux.alibaba.com>
Subject: Re: [PATCH 6.6.y 05/17] md: Don't register sync_thread for reshape directly
Date: Tue, 15 Dec 2026 15:35:23 -0500
Message-ID: <2026-12-15-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
References: <20261215094737.97638-6-yunye.zhao@linux.alibaba.com>
X-Mailing-List: linux-raid@vger.kernel.org
List-Id: <linux-raid.vger.kernel.org>
List-Post: <mailto:linux-raid@vger.kernel.org>
List-Help: <mailto:linux-raid+help@vger.kernel.org>
List-Subscribe: <mailto:linux-raid+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-raid+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-raid+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Fix this problem by remove the code to register sync_thread directly
> from raid10 and raid5. And let md_check_recovery() to register
> sync_thread.

This isn't safe on 6.6 as sent. Upstream relies on db5e653d7c9f ("md:
delay choosing sync action to md_start_sync()") and b42cd7b3a20d
("md/raid5: replace suspend with quiesce() callback"), which 6.6 doesn't
have.

With raid5_run() no longer setting MD_RECOVERY_RUNNING, a reassembled
array with a reshape in progress gets its first check_reshape() from
md_check_recovery() in raid5d. 6.6's setup_conf() sizes the scribble
buffer before prev_chunk_sectors is set, so for a reshape that adds disks
and shrinks the chunk size, resize_chunks() calls mddev_suspend() from
raid5d: the WARN_ON_ONCE fires and raid5d can deadlock waiting on
active_io.

-- 
Thanks,
Sasha
