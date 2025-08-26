package com.darrenthiores.native_ios_in_compose

import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier

@Composable
expect fun NativeButton(
    modifier: Modifier = Modifier,
    label: String,
    onClick: () -> Unit,
)